<#
.NOTES
    NAME: CodeGen.ps1
    Type: PowerShell

.SYNOPSIS
    Code generation helper functions for build\New-PublicFunctions.ps1

.DESCRIPTION
    Dot-sourced by New-PublicFunctions.ps1. Turns an operation model (see OpenApi.ps1) into the parameter
    list & the source code of one public function

    The generated code only uses syntax that works in Windows PowerShell 5.1

    This file only defines variables & functions, running it does nothing
#>

#Requires -Version 7.0

# Parameter names that can never be used for a spec parameter. Names are compared case insensitive
$ReservedParameterNames = @(
    # Common parameters
    'Verbose', 'Debug', 'ErrorAction', 'WarningAction', 'InformationAction', 'ErrorVariable', 'WarningVariable', 'InformationVariable'
    'OutVariable', 'OutBuffer', 'PipelineVariable', 'ProgressAction', 'WhatIf', 'Confirm'
    # Parameters that every generated function can add
    'AllResults', 'Accept', 'OutFile', 'InFile', 'Body', 'ContentType'
    # Automatic variables
    'Input', 'Args', 'This', 'Error', 'Host', 'Home', 'Pid', 'Pwd', 'Event', 'Sender', 'Matches', 'Profile', 'ForEach', 'Switch'
    'PSItem', 'Null', 'True', 'False', 'Headers', 'Data', 'ExecutionContext', 'MyInvocation', 'PSCmdlet', 'StackTrace', 'Ofs'
    'PSBoundParameters', 'PSCommandPath', 'PSScriptRoot', 'PSVersionTable', 'PSCulture', 'PSUICulture', 'PSHome', 'PSEdition'
    'ShellId', 'LastExitCode', 'NestedPromptLevel', 'EventArgs', 'EventSubscriber', 'SourceEventArgs', 'SourceArgs', 'ConsoleFileName'
    'IsWindows', 'IsLinux', 'IsMacOS', 'IsCoreCLR', 'Foreach', 'Env', 'Option', 'Options', 'Function', 'Process', 'Begin', 'End'
    # Variables that the generated function body uses
    'PathMap', 'QueryMap', 'BodyMap', 'PathValues', 'QueryValues', 'BodyValues', 'BoundName', 'BoundValue', 'RequestBody', 'MergedBody'
    'BodyKey', 'BodyProperty', 'RequestParameters', 'RequestTarget', 'PathKey', 'PassThrough'
)

function Get-SampleLiteral {
    # A literal value for help examples
    param ($Parameter)

    $Known = @{ owner = "'octocat'"; repo = "'Hello-World'"; org = "'github'"; username = "'octocat'"; team_slug = "'justice-league'" }

    if ($Parameter.Origin -eq 'Path' -and $Known.ContainsKey($Parameter.SpecName) -and $Parameter.Type -eq '[string]') { return $Known[$Parameter.SpecName] }

    $FromExample = Get-ScalarExample -Value $Parameter.Example
    if ($Parameter.ValidateSet.Count) {
        $First = $Parameter.ValidateSet[0]
        return $(if ($First -is [string]) { "'$($First -replace "'", "''")'" } else { [string]$First })
    }
    if ($FromExample -and $Parameter.Type -in '[string]', '[long]', '[double]') { return $FromExample }

    switch ($Parameter.Type) {
        '[string]'      { return "'<$($Parameter.SpecName -replace '[^A-Za-z0-9_.-]', '')>'" }
        '[long]'        { return '1' }
        '[double]'      { return '1' }
        '[datetime]'    { return '(Get-Date).AddDays(-7)' }
        '[string[]]'    { return "'value1', 'value2'" }
        '[long[]]'      { return '1, 2' }
        '[double[]]'    { return '1, 2' }
        '[bool[]]'      { return '$true' }
        '[object[]]'    { return "@(@{ key = 'value' })" }
        default         { return "@{ key = 'value' }" }
    }
}

function Get-FunctionParameterModels {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSReviewUnusedParameter', '', Justification = 'Spec & Cache are used inside the nested script blocks, which the analyzer does not follow')]
    <#
        Builds the final PowerShell parameter list of one operation, in declaration order:
        path, query (required first), body properties (required first), -Body, & the extras
        (-InFile, -ContentType, -AllResults, -OutFile, -Accept)
    #>
    param (
        [Parameter(Mandatory = $true)] $Model,
        [Parameter(Mandatory = $true)] $Spec,
        [Parameter(Mandatory = $true)] [hashtable]$Cache
    )

    $Used       = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    $Reserved   = [System.Collections.Generic.HashSet[string]]::new([string[]]$ReservedParameterNames, [System.StringComparer]::OrdinalIgnoreCase)
    $Result     = [System.Collections.Generic.List[object]]::new()

    $HasSets = ($Model.BodyKind -eq 'Json' -and -not $Model.BodyMixed -and @($Model.BodyProperties | Where-Object { $_.Required }).Count -gt 0)

    $NewParameter = {
        param($Source, [string]$Origin)

        $Name = ConvertTo-ParameterName -SpecName $Source.SpecName
        $Taken = {
            param([string]$Candidate)
            $Reserved.Contains($Candidate) -or $Used.Contains($Candidate) -or $Candidate -match 'Preference$' -or $Candidate -match '^PS[A-Z]'
        }
        if (& $Taken $Name) {
            $Name = if ($Name -ieq 'Body') { 'BodyText' } else { "$Origin$Name" }
            if (& $Taken $Name) { throw "Unable to create a unique parameter name for [ $($Source.SpecName) ] ($Origin) on [ $($Model.Method) $($Model.Path) ]" }
        }
        [void]$Used.Add($Name)

        $Type   = Get-PowerShellType -Flat $Source.Flat -Spec $Spec -Cache $Cache -Origin $Origin
        $Values = if ($Type -in '[string]', '[string[]]', '[long]', '[long[]]') { @(Get-EnumValues -Flat $Source.Flat -Spec $Spec -Cache $Cache) } else { @() }

        [PSCustomObject]@{
            Name            = $Name
            SpecName        = $Source.SpecName
            Origin          = $Origin
            Type            = $Type
            Mandatory       = [bool]$Source.Required
            ValidateSet     = $Values
            Description     = [string]$Source.Description
            Example         = $Source.Example
            Default         = $Source.Flat.Default
            Deprecated      = [bool]$Source.Flat.Deprecated
            CommaSeparated  = [bool]$Source.CommaSeparated
            Position        = -1
            PipelineByName  = ($Origin -eq 'Path')
            Sets            = 'All'
            DefaultValue    = $null
        }
    }

    # Path parameters in the order they appear in the url
    $PathParameters = @($Model.Parameters | Where-Object { $_.Origin -eq 'Path' })
    $PathOrder      = @([regex]::Matches($Model.Path, '\{([^}]+)\}') | ForEach-Object { $_.Groups[1].Value })
    $PathParameters = @($PathParameters | Sort-Object { $Index = [array]::IndexOf($PathOrder, $_.SpecName); if ($Index -lt 0) { 999 } else { $Index } })
    $Position = 0
    foreach ($Source in $PathParameters) {
        $Parameter = & $NewParameter $Source 'Path'
        $Parameter.Position = $Position++
        $Result.Add($Parameter)
    }

    $QueryParameters = @($Model.Parameters | Where-Object { $_.Origin -eq 'Query' })
    foreach ($Source in @($QueryParameters | Where-Object { $_.Required }) + @($QueryParameters | Where-Object { -not $_.Required })) { $Result.Add((& $NewParameter $Source 'Query')) }

    $Properties = @($Model.BodyProperties)
    foreach ($Source in @($Properties | Where-Object { $_.Required }) + @($Properties | Where-Object { -not $_.Required })) {
        $Parameter = & $NewParameter $Source 'Body'
        if ($HasSets -and $Source.Required) { $Parameter.Sets = 'DefaultOnly' }
        $Result.Add($Parameter)
    }

    $Special = {
        param([string]$Name, [string]$Type, [string]$Description, [bool]$Mandatory = $false, [string]$Sets = 'All')
        [PSCustomObject]@{
            Name = $Name; SpecName = ''; Origin = 'Special'; Type = $Type; Mandatory = $Mandatory; ValidateSet = @()
            Description = $Description; Example = $null; Default = $null; Deprecated = $false; Position = -1; PipelineByName = $false
            Sets = $Sets; DefaultValue = $null
        }
    }

    switch ($Model.BodyKind) {
        'Json' {
            $Description = if ($Model.BodyProperties.Count) {
                "The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values"
            } else { 'The request body. A hashtable, object, or array that is sent as JSON' }
            if ($Model.BodyDescription) { $Description = "$Description`n$($Model.BodyDescription)" }
            $Mandatory = (-not $Model.BodyProperties.Count -and $Model.BodyRequired)
            $Result.Add((& $Special 'Body' '[object]' $Description $(if ($HasSets) { $true } else { $Mandatory }) $(if ($HasSets) { 'BodyOnly' } else { 'All' })))
        }
        'Text' {
            $Result.Add((& $Special 'Body' '[string]' "The request body as text ($($Model.BodyContentType))" $Model.BodyRequired))
        }
        'Binary' {
            $Result.Add((& $Special 'InFile' '[string]' 'The path of the file whose content is uploaded as the request body' $true))
            $ContentTypeParameter = & $Special 'ContentType' '[string]' "The media type of the uploaded file, for example application/zip`nDefault value: application/octet-stream"
            $ContentTypeParameter.DefaultValue = "'application/octet-stream'"
            $Result.Add($ContentTypeParameter)
        }
    }

    if ($Model.HasPaging) {
        $Result.Add((& $Special 'AllResults' '[switch]' "Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used"))
    }
    if ($Model.IsDownload) {
        $Result.Add((& $Special 'OutFile' '[string]' 'The path of the file the downloaded content is saved to. A file info object is returned'))
    }
    $Result.Add((& $Special 'Accept' '[string]' "The Accept header (media type) of the request`nDefault value: application/vnd.github+json"))

    return ,$Result
}

function Format-ParameterBlock {
    param ($Parameter)

    $Lines = [System.Collections.Generic.List[string]]::new()

    $Settings = [System.Collections.Generic.List[string]]::new()
    if ($Parameter.Mandatory)       { $Settings.Add('Mandatory') }
    if ($Parameter.Position -ge 0)  { $Settings.Add("Position = $($Parameter.Position)") }
    if ($Parameter.PipelineByName)  { $Settings.Add('ValueFromPipelineByPropertyName') }

    switch ($Parameter.Sets) {
        'DefaultOnly' {
            # Required in the Default set, optional in the Body set
            $Lines.Add("        [Parameter(Mandatory, ParameterSetName = 'Default')]")
            $Lines.Add("        [Parameter(ParameterSetName = 'Body')]")
        }
        'BodyOnly' {
            $Lines.Add("        [Parameter(Mandatory, ParameterSetName = 'Body')]")
        }
        default {
            if ($Settings.Count) { $Lines.Add("        [Parameter($($Settings -join ', '))]") }
        }
    }

    if ($Parameter.ValidateSet.Count) {
        $Values = ($Parameter.ValidateSet | ForEach-Object { if ($_ -is [string]) { ConvertTo-SingleQuoted -Text $_ } else { [string]$_ } }) -join ', '
        $Lines.Add("        [ValidateSet($Values)]")
    }
    elseif ($Parameter.Mandatory -and $Parameter.Type -in '[string]', '[string[]]') {
        $Lines.Add('        [ValidateNotNullOrEmpty()]')
    }

    $Declaration = "        $($Parameter.Type)`$$($Parameter.Name)"
    if ($Parameter.DefaultValue) { $Declaration += " = $($Parameter.DefaultValue)" }
    $Lines.Add($Declaration)

    return ($Lines -join "`n")
}

function New-FunctionSource {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'Only builds the source text of a function in memory')]
    param (
        [Parameter(Mandatory = $true)] $Model,
        [Parameter(Mandatory = $true)] [string]$FunctionName,
        [Parameter(Mandatory = $true)] [string]$Alias,
        [Parameter(Mandatory = $true)] [string]$CategoryFolder,
        [Parameter(Mandatory = $true)] $Parameters,
        [Parameter(Mandatory = $true)] [string]$ApiVersion,
        [Parameter(Mandatory = $true)] [string]$GitHubPageUri
    )

    $IsWrite    = $Model.Method -ne 'GET'
    $HasSets    = [bool]@($Parameters | Where-Object { $_.Sets -ne 'All' }).Count
    $Path       = $Parameters | Where-Object { $_.Origin -eq 'Path' }
    $Query      = $Parameters | Where-Object { $_.Origin -eq 'Query' }
    $BodyProps  = $Parameters | Where-Object { $_.Origin -eq 'Body' }
    $Summary    = ((ConvertTo-HelpText -Text $Model.Summary) -split "`n")[0]

    #Region Help

    $Help = [System.Collections.Generic.List[string]]::new()
    $Help.Add('<#')
    $Help.Add('    .SYNOPSIS')
    $Help.Add("        $Summary")
    $Help.Add('')
    $Help.Add('    .DESCRIPTION')

    $Description = ConvertTo-HelpText -Text $Model.Description
    $Help.Add((Format-HelpBlock -Text "The $FunctionName cmdlet invokes the $($Model.Method) method of the $($Model.Path) endpoint ($Summary)"))
    if ($Description) { $Help.Add(''); $Help.Add((Format-HelpBlock -Text $Description)) }
    $Help.Add('')
    $Help.Add((Format-HelpBlock -Text "Endpoint: $($Model.Method) $($Model.Path)`nAPI version: $ApiVersion"))

    foreach ($Parameter in $Parameters) {
        $Help.Add('')
        $Help.Add("    .PARAMETER $($Parameter.Name)")

        $Text = ConvertTo-HelpText -Text $Parameter.Description
        if (-not $Text) { $Text = "The $($Parameter.SpecName) value of the request" }
        if ($Parameter.Origin -eq 'Body' -and $Parameter.Mandatory -and $HasSets) { $Text += "`n`nRequired unless -Body is used" }
        if ($Parameter.Origin -eq 'Path')  { $Text += "`n`nPath parameter [ $($Parameter.SpecName) ]" }
        if ($Parameter.Origin -eq 'Query') { $Text += "`n`nQuery parameter [ $($Parameter.SpecName) ]" }
        if ($Parameter.Origin -eq 'Body' -and $Parameter.SpecName -ne $Parameter.Name -and $Parameter.SpecName) { $Text += "`n`nBody property [ $($Parameter.SpecName) ]" }
        if ($Parameter.Deprecated) { $Text += "`n`nThis property is deprecated" }
        if ($null -ne $Parameter.Default -and $Parameter.Type -ne '[switch]' -and ($Parameter.Default -is [string] -or $Parameter.Default -is [ValueType])) {
            $DefaultText = ConvertTo-HelpText -Text ([string]$Parameter.Default)
            if ($DefaultText -and $DefaultText.Length -le 80) { $Text += "`n`nDefault value: $DefaultText" }
        }
        if ($Parameter.ValidateSet.Count) { $Text += "`n`nAllowed values:`n" + (($Parameter.ValidateSet | ForEach-Object { if ($_ -is [string]) { "'$_'" } else { [string]$_ } }) -join ', ') }
        $Help.Add((Format-HelpBlock -Text $Text))
    }

    # Examples
    $ExampleParts = [System.Collections.Generic.List[string]]::new()
    $Required = @($Parameters | Where-Object { $_.Mandatory -and $_.Origin -in 'Path', 'Query', 'Body' -and ($_.Sets -ne 'BodyOnly') })
    foreach ($Parameter in $Required) {
        $ExampleParts.Add($(if ($Parameter.Type -eq '[switch]') { "-$($Parameter.Name)" } else { "-$($Parameter.Name) $(Get-SampleLiteral -Parameter $Parameter)" }))
    }
    foreach ($Parameter in @($Parameters | Where-Object { $_.Origin -eq 'Special' -and $_.Mandatory })) {
        $ExampleParts.Add($(if ($Parameter.Name -eq 'InFile') { "-InFile '.\file.zip'" } elseif ($Parameter.Name -eq 'Body' -and $Parameter.Type -eq '[string]') { "-Body 'text'" } else { "-Body @{ key = 'value' }" }))
    }
    $BaseExample = (@($FunctionName) + @($ExampleParts)) -join ' '

    $Help.Add('')
    $Help.Add('    .EXAMPLE')
    $Help.Add("        $BaseExample")
    $Help.Add('')
    $Help.Add((Format-HelpBlock -Text "Invokes $($Model.Method) $($Model.Path)"))

    if ($Model.HasPaging) {
        $Help.Add(''); $Help.Add('    .EXAMPLE'); $Help.Add("        $BaseExample -AllResults"); $Help.Add('')
        $Help.Add((Format-HelpBlock -Text 'Returns the items of every page'))
    }
    if ($Model.IsDownload) {
        $Help.Add(''); $Help.Add('    .EXAMPLE'); $Help.Add("        $BaseExample -OutFile '.\download.bin'"); $Help.Add('')
        $Help.Add((Format-HelpBlock -Text 'Saves the downloaded content to a file'))
    }
    if ($Model.Method -ne 'GET' -and $Model.BodyKind -eq 'Json' -and $BodyProps.Count) {
        $Help.Add(''); $Help.Add('    .EXAMPLE')
        $BodyExample = (@($FunctionName) + @($Parameters | Where-Object { $_.Origin -eq 'Path' } | ForEach-Object { "-$($_.Name) $(Get-SampleLiteral -Parameter $_)" }) + "-Body @{ $($BodyProps[0].SpecName) = $(if ($BodyProps[0].Type -eq '[switch]') { '$true' } else { Get-SampleLiteral -Parameter $BodyProps[0] }) }") -join ' '
        $Help.Add("        $BodyExample"); $Help.Add('')
        $Help.Add((Format-HelpBlock -Text 'Sends the request body from a hashtable, parameters override the keys of -Body'))
    }

    $Help.Add('')
    $Help.Add('    .INPUTS')
    $Help.Add('        Objects with properties named like the path parameters can be piped to this function')
    $Help.Add('')
    $Help.Add('    .OUTPUTS')
    $Help.Add('        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)')

    $Help.Add('')
    $Help.Add('    .NOTES')
    $Notes = [System.Collections.Generic.List[string]]::new()
    $Notes.Add("OperationId: $($Model.OperationId)")
    $Notes.Add("Category: $($Model.Category)$(if ($Model.Subcategory) { " / $($Model.Subcategory)" })")
    if ($Model.Deprecated)          { $Notes.Add('Deprecated: this endpoint is deprecated by GitHub') }
    if ($Model.GitHubCloudOnly)     { $Notes.Add('GitHub Cloud only: the endpoint is not available on GitHub Enterprise Server') }
    if (-not $Model.EnabledForGitHubApps) { $Notes.Add('Not enabled for GitHub Apps') }
    if ($Model.IsUpload)            { $Notes.Add('Upload endpoint: sent to the uploads.github.com base uri') }
    if ($Model.IsBoolean)           { $Notes.Add('Boolean endpoint: returns $true for a 204 response & $false for a 404 response') }
    if ($Model.HeaderParameters.Count) { $Notes.Add("Header parameters that are not exposed: $((@($Model.HeaderParameters | ForEach-Object { $_.SpecName }) -join ', '))") }
    $Help.Add((Format-HelpBlock -Text (ConvertTo-HelpText -Text ($Notes -join "`n"))))

    $Help.Add('')
    $Help.Add('    .LINK')
    if ($Model.DocsUrl) { $Help.Add("        $(Add-ApiVersionToUrl -Url $Model.DocsUrl -ApiVersion $ApiVersion)") }
    $Help.Add("        $GitHubPageUri/site/$CategoryFolder/$FunctionName.html")
    $Help.Add('#>')

    #EndRegion Help

    #Region Code

    $Binding = [System.Collections.Generic.List[string]]::new()
    if ($HasSets) { $Binding.Add("DefaultParameterSetName = 'Default'") }
    if ($IsWrite) {
        $Binding.Add('SupportsShouldProcess = $true')
        $Binding.Add("ConfirmImpact = '$(if ($Model.Method -eq 'DELETE') { 'High' } else { 'Medium' })'")
    }
    $Binding.Add('PositionalBinding = $false')

    $Code = [System.Collections.Generic.List[string]]::new()
    $Code.Add("function $FunctionName {")
    $Code.AddRange($Help)
    $Code.Add('')
    # Spec parameters that are named like a secret are plain text because the API needs plain text
    foreach ($Parameter in @($Parameters | Where-Object { $_.Origin -ne 'Special' -and $_.Name -match '(?i)pass|cred|secret' })) {
        $Code.Add("    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', '$($Parameter.Name)')]")
    }
    if (@($Parameters | Where-Object { $_.Name -match '(?i)user(name)?$' }).Count -and @($Parameters | Where-Object { $_.Name -match '(?i)pass' }).Count) {
        $Code.Add("    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingUsernameAndPasswordParams', '')]")
    }
    $Code.Add("    [CmdletBinding($($Binding -join ', '))]")
    $Code.Add("    [Alias('$Alias')]")
    $Code.Add('    param (')
    $Code.Add(((@($Parameters | ForEach-Object { Format-ParameterBlock -Parameter $_ })) -join ",`n`n"))
    $Code.Add('    )')
    $Code.Add('')
    $Code.Add('    process {')
    $Code.Add('')

    if ($Model.Deprecated) {
        $Code.Add("        Write-Warning 'The $($Model.Method) $($Model.Path) endpoint is deprecated by GitHub'")
        $Code.Add('')
    }

    $MapLine = { param([string]$Variable, $Items) "        `$$Variable = @{ $((@($Items | ForEach-Object { "$($_.Name) = $(ConvertTo-SingleQuoted -Text $_.SpecName)" })) -join '; ') }" }
    if ($Path)      { $Code.Add((& $MapLine 'PathMap' $Path)) }
    if ($Query)     { $Code.Add((& $MapLine 'QueryMap' $Query)) }
    if ($BodyProps) { $Code.Add((& $MapLine 'BodyMap' $BodyProps)) }

    if ($Path -or $Query -or $BodyProps) {
        $Code.Add('')
        if ($Path)      { $Code.Add('        $PathValues = @{}') }
        if ($Query)     { $Code.Add('        $QueryValues = @{}') }
        if ($BodyProps) { $Code.Add('        $BodyValues = @{}') }
        $Code.Add('        foreach ($BoundName in $PSBoundParameters.Keys) {')
        $Code.Add('            $BoundValue = $PSBoundParameters[$BoundName]')
        $Code.Add('            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }')
        $Conditions = [System.Collections.Generic.List[string]]::new()
        if ($Path)      { $Conditions.Add('if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }') }
        if ($Query)     { $Conditions.Add('if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }') }
        if ($BodyProps) { $Conditions.Add('if ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }') }
        for ($Index = 0; $Index -lt $Conditions.Count; $Index++) {
            $Code.Add("            $(if ($Index) { 'else' })$($Conditions[$Index])")
        }
        $Code.Add('        }')
        $Code.Add('')
    }

    if ($Model.HasPaging) {
        $PerPage = $Query | Where-Object { $_.SpecName -eq 'per_page' }
        if ($PerPage) {
            $Code.Add("        if (`$AllResults -and -not `$PSBoundParameters.ContainsKey('$($PerPage.Name)')) { `$QueryValues['per_page'] = 100 }")
            $Code.Add('')
        }
    }

    if ($BodyProps) {
        $Code.Add('        $RequestBody = $null')
        $Code.Add("        if (`$PSBoundParameters.ContainsKey('Body')) { `$RequestBody = `$Body }")
        $Code.Add('        if ($BodyValues.Count) {')
        $Code.Add('            $MergedBody = [ordered]@{}')
        $Code.Add('            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }')
        $Code.Add('            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }')
        if ($Model.BodyMixed) {
            $Code.Add("            elseif (`$null -ne `$RequestBody) { throw 'The -Body value must be a hashtable or object when it is combined with other body parameters' }")
        }
        $Code.Add('            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }')
        $Code.Add('            $RequestBody = $MergedBody')
        $Code.Add('        }')
        $Code.Add('')
    }

    $Code.Add('        $RequestParameters = @{')
    $Code.Add("            Method      = '$($Model.Method)'")
    $Code.Add("            Path        = $(ConvertTo-SingleQuoted -Text $Model.Path)")
    $Code.Add("            OperationId = $(ConvertTo-SingleQuoted -Text $Model.OperationId)")
    if ($Path)  { $Code.Add('            PathParameters = $PathValues') }
    if ($Model.IsBoolean)           { $Code.Add('            StatusCodeAsBoolean = $true') }
    if ($Model.IsUpload)            { $Code.Add('            UseUploadUri = $true') }
    if ($Model.BodyKind -eq 'Binary') { $Code.Add('            InFile = $InFile'); $Code.Add('            ContentType = $ContentType') }
    if ($Model.BodyKind -eq 'Text')   { $Code.Add("            ContentType = $(ConvertTo-SingleQuoted -Text $Model.BodyContentType)") }
    if ($Model.PaginationProperty) { $Code.Add("            PaginationProperty = $(ConvertTo-SingleQuoted -Text $Model.PaginationProperty)") }
    $Code.Add('        }')

    if ($Query)     { $Code.Add('        if ($QueryValues.Count) { $RequestParameters[''Query''] = $QueryValues }') }
    $CommaSeparated = @($Query | Where-Object { $_.CommaSeparated })
    if ($CommaSeparated.Count) { $Code.Add("        `$RequestParameters['CommaSeparatedQuery'] = @($((@($CommaSeparated | ForEach-Object { ConvertTo-SingleQuoted -Text $_.SpecName })) -join ', '))") }
    if ($BodyProps) { $Code.Add('        if ($null -ne $RequestBody) { $RequestParameters[''Body''] = $RequestBody }') }

    $PassThrough = [System.Collections.Generic.List[string]]::new()
    if ($Model.BodyKind -in 'Text') { $PassThrough.Add("'Body'") }
    if ($Model.BodyKind -eq 'Json' -and -not $BodyProps) { $PassThrough.Add("'Body'") }
    $PassThrough.Add("'Accept'")
    if ($Model.HasPaging)  { $PassThrough.Add("'AllResults'") }
    if ($Model.IsDownload) { $PassThrough.Add("'OutFile'") }
    $Code.Add("        foreach (`$PassThrough in $($PassThrough -join ', ')) { if (`$PSBoundParameters.ContainsKey(`$PassThrough)) { `$RequestParameters[`$PassThrough] = `$PSBoundParameters[`$PassThrough] } }")
    $Code.Add('')

    $Invoke = 'try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }'
    if ($IsWrite) {
        $Code.Add('        $RequestTarget = $RequestParameters.Path')
        if ($Path) { $Code.Add('        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }') }
        $Code.Add('')
        $Code.Add("        if (`$PSCmdlet.ShouldProcess(`$RequestTarget, $(ConvertTo-SingleQuoted -Text "$($Model.Method) $Summary"))) {")
        $Code.Add("            $Invoke")
        $Code.Add('        }')
    }
    else {
        $Code.Add("        $Invoke")
    }

    $Code.Add('')
    $Code.Add('    }')
    $Code.Add('}')

    #EndRegion Code

    return (($Code -join "`n") + "`n")
}
