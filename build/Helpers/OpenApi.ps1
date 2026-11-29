<#
.NOTES
    NAME: OpenApi.ps1
    Type: PowerShell

.SYNOPSIS
    OpenAPI 3 helper functions for build\New-PublicFunctions.ps1

.DESCRIPTION
    Dot-sourced by New-PublicFunctions.ps1. Resolves $ref pointers (with a cycle guard & a cache),
    flattens schemas (allOf / oneOf / anyOf), & turns one spec operation into a plain "operation model"
    that the code generator renders

    This file only defines functions, running it does nothing
#>

#Requires -Version 7.0

function Resolve-OpenApiRef {
    # Follows a chain of $ref pointers (#/components/...) & returns the target node
    param (
        $Node,
        [Parameter(Mandatory = $true)]
        $Spec
    )

    $Depth = 0
    while ($Node -is [System.Collections.IDictionary] -and $Node.Contains('$ref')) {

        $Depth++
        if ($Depth -gt 32) { throw "Circular `$ref chain at [ $($Node['$ref']) ]" }

        $Pointer = [string]$Node['$ref']
        if (-not $Pointer.StartsWith('#/')) { throw "Only local `$ref pointers are supported, found [ $Pointer ]" }

        $Current = $Spec
        foreach ($Segment in ($Pointer.Substring(2) -split '/')) {
            $Segment = $Segment.Replace('~1', '/').Replace('~0', '~')
            if ($Current -isnot [System.Collections.IDictionary] -or -not $Current.Contains($Segment)) { throw "Unable to resolve `$ref [ $Pointer ]" }
            $Current = $Current[$Segment]
        }
        $Node = $Current
    }

    return $Node
}

function Get-OpenApiSchema {
    <#
        Returns a flat, easy to use view of a schema:
            Type, Format, Description, Enum, Default, Example, Nullable, Deprecated, Items (raw),
            Properties (ordered name -> raw schema), Required, HasAdditional, NonObjectVariant
        allOf members are merged, oneOf / anyOf variants are merged into one object (a property is only
        required when every variant requires it)
    #>
    param (
        $Schema,
        [Parameter(Mandatory = $true)]
        $Spec,
        [Parameter(Mandatory = $true)]
        [hashtable]$Cache,
        [System.Collections.Generic.HashSet[string]]$Seen = [System.Collections.Generic.HashSet[string]]::new()
    )

    $Ref = $null
    if ($Schema -is [System.Collections.IDictionary] -and $Schema.Contains('$ref')) {
        $Ref = [string]$Schema['$ref']
        if ($Cache.ContainsKey($Ref)) { return $Cache[$Ref] }
    }

    $Flat = [ordered]@{
        Type = $null; Format = $null; Description = $null; Enum = $null; Default = $null; Example = $null
        Nullable = $false; Deprecated = $false; Items = $null
        Properties = [ordered]@{}; Required = [System.Collections.Generic.List[string]]::new()
        HasAdditional = $false; NonObjectVariant = $false
    }

    # Circular reference, the type is all that callers need
    if ($Ref -and -not $Seen.Add($Ref)) { $Flat.Type = 'object'; return $Flat }

    $Node = Resolve-OpenApiRef -Node $Schema -Spec $Spec
    if ($Node -isnot [System.Collections.IDictionary]) { $Node = @{} }

    $MergeFrom = {
        param($Other, [bool]$WithRequired)
        foreach ($Name in $Other.Properties.Keys) { if (-not $Flat.Properties.Contains($Name)) { $Flat.Properties[$Name] = $Other.Properties[$Name] } }
        if ($WithRequired) { foreach ($Name in $Other.Required) { if (-not $Flat.Required.Contains($Name)) { $Flat.Required.Add($Name) } } }
        foreach ($Key in 'Type', 'Format', 'Description', 'Enum', 'Default', 'Example', 'Items') { if ($null -eq $Flat[$Key] -and $null -ne $Other[$Key]) { $Flat[$Key] = $Other[$Key] } }
        if ($Other.Nullable)         { $Flat.Nullable = $true }
        if ($Other.HasAdditional)    { $Flat.HasAdditional = $true }
        if ($Other.NonObjectVariant) { $Flat.NonObjectVariant = $true }
    }

    # Own keywords first so they win over merged members
    if ($Node.Contains('type'))        { $Flat.Type = [string]$Node['type'] }
    if ($Node.Contains('format'))      { $Flat.Format = [string]$Node['format'] }
    if ($Node.Contains('description')) { $Flat.Description = [string]$Node['description'] }
    if ($Node.Contains('enum'))        { $Flat.Enum = @($Node['enum']) }
    if ($Node.Contains('default'))     { $Flat.Default = $Node['default'] }
    if ($Node.Contains('example'))     { $Flat.Example = $Node['example'] }
    if ($Node.Contains('nullable'))    { $Flat.Nullable = [bool]$Node['nullable'] }
    if ($Node.Contains('deprecated'))  { $Flat.Deprecated = [bool]$Node['deprecated'] }
    if ($Node.Contains('items'))       { $Flat.Items = $Node['items'] }
    if ($Node.Contains('additionalProperties') -and $Node['additionalProperties'] -ne $false) { $Flat.HasAdditional = $true }
    if ($Node.Contains('properties') -and $Node['properties'] -is [System.Collections.IDictionary]) {
        foreach ($Name in $Node['properties'].Keys) { $Flat.Properties[$Name] = $Node['properties'][$Name] }
    }
    if ($Node.Contains('required') -and $Node['required'] -is [System.Collections.IEnumerable]) {
        foreach ($Name in $Node['required']) { if (-not $Flat.Required.Contains([string]$Name)) { $Flat.Required.Add([string]$Name) } }
    }

    if ($Node.Contains('allOf')) {
        foreach ($Member in $Node['allOf']) { & $MergeFrom (Get-OpenApiSchema -Schema $Member -Spec $Spec -Cache $Cache -Seen $Seen) $true }
    }

    foreach ($Keyword in 'oneOf', 'anyOf') {
        if (-not $Node.Contains($Keyword)) { continue }

        $Variants       = @(foreach ($Member in $Node[$Keyword]) { Get-OpenApiSchema -Schema $Member -Spec $Spec -Cache $Cache -Seen $Seen })
        $ObjectVariants = @($Variants | Where-Object { $_.Type -eq 'object' -or ($null -eq $_.Type -and $_.Properties.Count) })
        $Types          = @($Variants | ForEach-Object { if ($_.Type) { $_.Type } else { 'object' } } | Select-Object -Unique)

        if ($ObjectVariants.Count -lt $Variants.Count) { $Flat.NonObjectVariant = $true }

        foreach ($Variant in $Variants) { & $MergeFrom $Variant $false }

        if ($ObjectVariants.Count -eq $Variants.Count) {
            $Common = $null
            foreach ($Variant in $ObjectVariants) { $Common = if ($null -eq $Common) { @($Variant.Required) } else { @($Common | Where-Object { $Variant.Required -contains $_ }) } }
            foreach ($Name in $Common) { if (-not $Flat.Required.Contains($Name)) { $Flat.Required.Add($Name) } }
        }

        if (-not $Node.Contains('type')) { $Flat.Type = if ($Types.Count -eq 1) { $Types[0] } else { 'mixed' } }
    }

    if ($null -eq $Flat.Type -and $Flat.Properties.Count) { $Flat.Type = 'object' }

    if ($Ref) {
        [void]$Seen.Remove($Ref)
        $Cache[$Ref] = $Flat
    }
    return $Flat
}

function Get-OpenApiResponseSchema {
    # The flat schema of the application/json content of a response, or $null
    param ($Response, $Spec, [hashtable]$Cache)

    $Response = Resolve-OpenApiRef -Node $Response -Spec $Spec
    if ($Response -isnot [System.Collections.IDictionary] -or -not $Response.Contains('content')) { return $null }

    $Content = $Response['content']
    foreach ($Type in $Content.Keys) {
        if ($Type -like 'application/json*' -and $Content[$Type].Contains('schema')) { return (Get-OpenApiSchema -Schema $Content[$Type]['schema'] -Spec $Spec -Cache $Cache) }
    }
    return $null
}

function Get-PowerShellType {
    # Maps a flat schema to a PowerShell type literal, booleans are switches
    param (
        $Flat,
        $Spec,
        [hashtable]$Cache,
        [string]$Origin = 'Body'
    )

    switch ($Flat.Type) {
        'string'    { if ($Origin -eq 'Query' -and $Flat.Format -eq 'date-time') { return '[datetime]' } return '[string]' }
        'integer'   { return '[long]' }
        'number'    { return '[double]' }
        'boolean'   { return '[switch]' }
        'array' {
            $Items = if ($Flat.Items) { Get-OpenApiSchema -Schema $Flat.Items -Spec $Spec -Cache $Cache } else { $null }
            switch ($Items.Type) {
                'string'    { return '[string[]]' }
                'integer'   { return '[long[]]' }
                'number'    { return '[double[]]' }
                'boolean'   { return '[bool[]]' }
                default     { return '[object[]]' }
            }
        }
        default     { return '[object]' }
    }
}

function Get-EnumValues {
    # The values that can be used in a ValidateSet (strings or integers), or an empty array
    param ($Flat, $Spec, [hashtable]$Cache)

    $Values = $Flat.Enum
    if ($Flat.Type -eq 'array' -and $Flat.Items) { $Values = (Get-OpenApiSchema -Schema $Flat.Items -Spec $Spec -Cache $Cache).Enum }
    if (-not $Values) { return @() }

    $Values = @($Values | Where-Object { $null -ne $_ })
    if (-not $Values.Count) { return @() }
    if (@($Values | Where-Object { $_ -isnot [string] -and $_ -isnot [int] -and $_ -isnot [long] }).Count) { return @() }
    if (@($Values | Where-Object { $_ -is [string] -and $_ -match '[^\x20-\x7E]' }).Count) { return @() }
    if ($Flat.Type -eq 'integer' -and @($Values | Where-Object { $_ -is [string] }).Count) { return @() }
    return $Values
}

function Get-ScalarExample {
    # A short literal for help examples, or $null
    param ($Value)

    if ($Value -is [string] -and $Value.Length -le 60 -and $Value -notmatch '[^\x20-\x7E]') { return "'" + ($Value -replace "'", "''") + "'" }
    if ($Value -is [int] -or $Value -is [long] -or $Value -is [double]) { return ([string]$Value) }
    return $null
}

function Get-OperationModel {
    param (
        [Parameter(Mandatory = $true)] $Spec,
        [Parameter(Mandatory = $true)] [string]$Path,
        [Parameter(Mandatory = $true)] [string]$Method,
        [Parameter(Mandatory = $true)] [hashtable]$Cache
    )

    $PathItem   = $Spec.paths[$Path]
    $Operation  = $PathItem[$Method]
    $GitHub     = if ($Operation.Contains('x-github')) { $Operation['x-github'] } else { @{} }

    $Model = [ordered]@{
        Path            = $Path
        Method          = $Method.ToUpperInvariant()
        OperationId     = [string]$Operation['operationId']
        Summary         = [string]$Operation['summary']
        Description     = [string]$Operation['description']
        Category        = if ($GitHub.Contains('category')) { [string]$GitHub['category'] } else { [string]$Operation['tags'][0] }
        Subcategory     = if ($GitHub.Contains('subcategory')) { [string]$GitHub['subcategory'] } else { '' }
        Deprecated      = [bool]($Operation.Contains('deprecated') -and $Operation['deprecated'])
        GitHubCloudOnly = [bool]($GitHub.Contains('githubCloudOnly') -and $GitHub['githubCloudOnly'])
        EnabledForGitHubApps = if ($GitHub.Contains('enabledForGitHubApps')) { [bool]$GitHub['enabledForGitHubApps'] } else { $true }
        DocsUrl         = if ($Operation.Contains('externalDocs')) { [string]$Operation['externalDocs']['url'] } else { '' }
        IsUpload        = $false
        Parameters      = [System.Collections.Generic.List[object]]::new()
        HeaderParameters = [System.Collections.Generic.List[object]]::new()
        BodyKind        = 'None'            # None | Json | Text | Binary
        BodyContentType = ''
        BodyRequired    = $false
        BodyDescription = ''
        BodyProperties  = [System.Collections.Generic.List[object]]::new()
        BodyMixed       = $false            # the body can also be an array or string, -Body is accepted next to the properties
        BodyExample     = $null
        IgnoredBody     = $false           # a GET operation that lists a request body in the spec
        IsBoolean       = $false
        IsDownload      = $false
        PaginationProperty = $null
        HasPaging       = $false
        SuccessCodes    = @()
    }

    if ([string]::IsNullOrWhiteSpace($Model.OperationId)) { throw "Operation [ $Method $Path ] has no operationId" }

    if ($Operation.Contains('servers')) {
        foreach ($Server in $Operation['servers']) { if ($Server['url'] -match 'uploads\.github\.com') { $Model.IsUpload = $true } }
    }

    # Path level & operation level parameters, an operation parameter replaces a path parameter with the same name & location
    $Raw = [System.Collections.Generic.List[object]]::new()
    if ($PathItem.Contains('parameters')) { foreach ($Parameter in $PathItem['parameters']) { $Raw.Add((Resolve-OpenApiRef -Node $Parameter -Spec $Spec)) } }
    if ($Operation.Contains('parameters')) {
        foreach ($Parameter in $Operation['parameters']) {
            $Resolved = Resolve-OpenApiRef -Node $Parameter -Spec $Spec
            $Existing = $Raw | Where-Object { $_['name'] -eq $Resolved['name'] -and $_['in'] -eq $Resolved['in'] } | Select-Object -First 1
            if ($Existing) { [void]$Raw.Remove($Existing) }
            $Raw.Add($Resolved)
        }
    }

    foreach ($Parameter in $Raw) {
        $SchemaNode = if ($Parameter.Contains('schema')) { $Parameter['schema'] } else { @{ type = 'string' } }
        $Flat       = Get-OpenApiSchema -Schema $SchemaNode -Spec $Spec -Cache $Cache
        $Entry = [PSCustomObject]@{
            SpecName    = [string]$Parameter['name']
            Origin      = switch ($Parameter['in']) { 'path' { 'Path' } 'query' { 'Query' } 'header' { 'Header' } default { [string]$Parameter['in'] } }
            Required    = [bool](($Parameter.Contains('required') -and $Parameter['required']) -or $Parameter['in'] -eq 'path')
            Flat        = $Flat
            Description = [string]$(if ($Parameter.Contains('description')) { $Parameter['description'] } else { $Flat.Description })
            Example     = $(if ($Parameter.Contains('example')) { $Parameter['example'] } else { $Flat.Example })
            CommaSeparated = [bool]($Parameter.Contains('explode') -and $Parameter['explode'] -eq $false -and $Parameter['in'] -eq 'query')
        }
        if ($Entry.Origin -eq 'Header') { $Model.HeaderParameters.Add($Entry) }
        elseif ($Entry.Origin -in 'Path', 'Query') { $Model.Parameters.Add($Entry) }
        else { throw "Unsupported parameter location [ $($Parameter['in']) ] on [ $Method $Path ]" }
    }

    # Request body
    # A request body on a GET operation is a spec artifact (examples without a schema), GitHub never reads it
    if ($Operation.Contains('requestBody') -and $Model.Method -eq 'GET') { $Model.IgnoredBody = $true }
    elseif ($Operation.Contains('requestBody')) {

        $Body = Resolve-OpenApiRef -Node $Operation['requestBody'] -Spec $Spec
        $Model.BodyRequired     = [bool]($Body.Contains('required') -and $Body['required'])
        $Model.BodyDescription  = if ($Body.Contains('description')) { [string]$Body['description'] } else { '' }
        $Content                = $Body['content']
        $Types                  = @($Content.Keys)

        $Chosen = $Types | Where-Object { $_ -like 'application/json*' } | Select-Object -First 1
        if (-not $Chosen) { $Chosen = $Types | Select-Object -First 1 }
        $Model.BodyContentType = [string]$Chosen

        if ($Chosen -like 'application/json*') {

            $Model.BodyKind = 'Json'
            $Media  = $Content[$Chosen]
            $Flat   = if ($Media.Contains('schema')) { Get-OpenApiSchema -Schema $Media['schema'] -Spec $Spec -Cache $Cache } else { Get-OpenApiSchema -Schema @{ type = 'object' } -Spec $Spec -Cache $Cache }

            if ($Media.Contains('examples') -and $Media['examples'].Count) {
                $FirstExample = Resolve-OpenApiRef -Node @($Media['examples'].Values)[0] -Spec $Spec
                if ($FirstExample -is [System.Collections.IDictionary] -and $FirstExample.Contains('value') -and $FirstExample['value'] -is [System.Collections.IDictionary]) { $Model.BodyExample = $FirstExample['value'] }
            }

            if ($Flat.Type -in 'array', 'string', 'integer', 'number', 'boolean') {
                # Only -Body is generated, the raw value is passed through
            }
            else {
                $Model.BodyMixed = [bool]$Flat.NonObjectVariant
                foreach ($Name in $Flat.Properties.Keys) {
                    $PropertyFlat = Get-OpenApiSchema -Schema $Flat.Properties[$Name] -Spec $Spec -Cache $Cache
                    $Example = if ($Model.BodyExample -and $Model.BodyExample.Contains($Name)) { $Model.BodyExample[$Name] } else { $PropertyFlat.Example }
                    $Model.BodyProperties.Add([PSCustomObject]@{
                        SpecName    = [string]$Name
                        Origin      = 'Body'
                        Required    = [bool](($Flat.Required -contains $Name) -and -not $Model.BodyMixed)
                        Flat        = $PropertyFlat
                        Description = [string]$PropertyFlat.Description
                        Example     = $Example
                        CommaSeparated = $false
                    })
                }
            }
        }
        elseif ($Chosen -like 'text/*')                 { $Model.BodyKind = 'Text' }
        elseif ($Chosen -eq 'application/octet-stream') { $Model.BodyKind = 'Binary' }
        else { throw "Unsupported request body content type [ $Chosen ] on [ $Method $Path ]" }
    }

    # Responses
    $Codes = @($Operation['responses'].Keys | ForEach-Object { [string]$_ })
    $Model.SuccessCodes = @($Codes | Where-Object { $_ -match '^2' } | Sort-Object)

    $JsonSuccess = $null
    foreach ($Code in $Model.SuccessCodes) {
        $Schema = Get-OpenApiResponseSchema -Response $Operation['responses'][$Code] -Spec $Spec -Cache $Cache
        if ($Schema -and -not $JsonSuccess) { $JsonSuccess = $Schema }
    }

    if ($Model.Method -eq 'GET' -and $Model.SuccessCodes -contains '204' -and $Codes -contains '404' -and @($Model.SuccessCodes | Where-Object { $_ -ne '204' }).Count -eq 0) { $Model.IsBoolean = $true }

    if ($Model.Method -eq 'GET') {
        $Resolved200 = if ($Codes -contains '200') { Resolve-OpenApiRef -Node $Operation['responses']['200'] -Spec $Spec } else { $null }
        $HasContent  = [bool]($Resolved200 -and $Resolved200.Contains('content'))
        if ($Codes -contains '302' -and -not $HasContent) { $Model.IsDownload = $true }
        if ($HasContent -and $Resolved200['content'].Contains('application/octocat-stream')) { $Model.IsDownload = $true }
    }

    if ($JsonSuccess -and $JsonSuccess.Type -eq 'object') {
        $ArrayProperties = @(foreach ($Name in $JsonSuccess.Properties.Keys) { if ((Get-OpenApiSchema -Schema $JsonSuccess.Properties[$Name] -Spec $Spec -Cache $Cache).Type -eq 'array') { $Name } })
        $HasTotal        = @($JsonSuccess.Properties.Keys | Where-Object { $_ -like 'total_*' }).Count -gt 0
        if ($HasTotal -and $ArrayProperties.Count -ge 1) { $Model.PaginationProperty = $ArrayProperties[0] }
    }

    $Model.HasPaging = [bool]($Model.Method -eq 'GET' -and @($Model.Parameters | Where-Object { $_.Origin -eq 'Query' -and $_.SpecName -in 'page', 'per_page', 'before', 'after' }).Count)

    return [PSCustomObject]$Model
}
