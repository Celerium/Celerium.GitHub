<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: New-PublicFunctions.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2025-11-01
        EMAIL:   celerium@Celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Generates the public functions from the GitHub REST API OpenAPI description

.DESCRIPTION
    The New-PublicFunctions.ps1 script reads the GitHub REST API OpenAPI 3 json file
    (docs\api.github.com.<api version>.json) and generates one public function for every operation in the spec

    - GET operations are generated as Get- functions, POST as New-, PUT & PATCH as Set-, & DELETE as Remove-
    - Function names are Verb-GitHub<Noun>, the noun is derived from the operationId (see the naming rules
      & the $NameOverrides table in this script)
    - Every function has a Get-GH<Noun> alias
    - Functions are written to Public\<Category>\<Function>.ps1, Category is the x-github category of the operation
    - Every function calls Invoke-GitHubRequest (Public\Core) which handles authentication, pagination,
      rate limits, & errors

    Every function that is not a GET function is a "write" function & supports -WhatIf & -Confirm

    The script never deletes a file. Files in the Public category folders that are no longer generated are moved to
    the archive folder (build\Archive\<date>) so nothing is lost. The Public\Core folder is hand written & never touched

    The script also keeps the following files in sync with the generated functions:
        - Celerium.GitHub.psd1 (FunctionsToExport & AliasesToExport, built from every function in Public\**\*.ps1)
        - docs\endpoints.csv (every operation in the spec & the Core commands)

    Running the script twice in a row changes nothing the second time

.PARAMETER ModuleName
    The name of the module to generate functions for

    Example: Celerium.GitHub

.PARAMETER JsonSpec
    Path to the GitHub OpenAPI json file

    By default the newest docs\api.github.com.<yyyy-MM-dd>.json file is used

.PARAMETER GitHubPageUri
    Base uri of the GitHub pages site which is used for the help .LINK values

.EXAMPLE
    .\New-PublicFunctions.ps1

    Regenerates every public function, the module manifest export lists, & the endpoints.csv file

.EXAMPLE
    .\New-PublicFunctions.ps1 -WhatIf

    Shows what would be generated without writing any files

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 7.0

#Region     [ Parameters ]

[CmdletBinding(SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$ModuleName = 'Celerium.GitHub',

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$JsonSpec,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$GitHubPageUri = 'https://celerium.github.io/Celerium.GitHub'
    )

#EndRegion  [ Parameters ]

#Region     [ Configuration ]

# Curated function names for operations the naming algorithm can not name uniquely (operationId -> function name)
# Every other collision of a get / list pair is resolved automatically, the list operation gets the suffix List
$NameOverrides = @{
    'issues/remove-label' = 'Remove-GitHubIssueLabelFromIssue'
}

# operationId prefix -> noun word, for prefixes that are not simply the singular of the prefix
$PrefixOverrides = @{
    'repos'                 = 'Repository'
    'pulls'                 = 'PullRequest'
    'orgs'                  = 'Organization'
    'codes-of-conduct'      = 'CodeOfConduct'
    'security-advisories'   = 'SecurityAdvisory'
    'private-registries'    = 'PrivateRegistry'
    'rate-limit'            = 'RateLimit'
}

# operationId prefixes that are used as they are (not singularized)
$PrefixKeep = @(
    'actions', 'analytics', 'metrics', 'statistics', 'settings', 'status', 'billing', 'copilot', 'dependabot', 'git', 'gitignore'
    'markdown', 'meta', 'search', 'activity', 'classroom', 'oidc', 'hosted-compute'
)

# The leading word of the operationId action that is removed, per HTTP method (the first match is removed)
$StripVerbs = @{
    GET     = @('get', 'list')
    POST    = @('create')
    PUT     = @('create-or-update', 'set', 'update')
    PATCH   = @('update', 'set')
    DELETE  = @('delete', 'remove')
}

$VerbMap        = @{ GET = 'Get'; POST = 'New'; PUT = 'Set'; PATCH = 'Set'; DELETE = 'Remove' }
$MethodOrder    = @('get', 'post', 'put', 'patch', 'delete')

# Folder names in the Public folder that are never generated or archived
$HandWrittenFolders = @('Core')

#EndRegion  [ Configuration ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath       = Split-Path -Path $PSScriptRoot -Parent
$DocsPath       = Join-Path -Path $RootPath -ChildPath 'docs'
$ModulePath     = Join-Path -Path $RootPath -ChildPath $ModuleName
$PublicPath     = Join-Path -Path $ModulePath -ChildPath 'Public'
$ManifestPath   = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psd1"
$CsvPath        = Join-Path -Path $DocsPath -ChildPath 'endpoints.csv'
$DocsCsvPath    = Join-Path -Path $DocsPath -ChildPath 'DocumentationEndpoints.csv'
$ExamplesPath   = Join-Path -Path $RootPath -ChildPath 'examples'
$ArchiveRoot    = Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath 'Archive'
$ArchivePath    = Join-Path -Path $ArchiveRoot -ChildPath (Get-Date -Format 'yyyyMMdd-HHmmss')

foreach ($Helper in 'Naming', 'OpenApi', 'CodeGen', 'Output') { . (Join-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath 'Helpers') -ChildPath "$Helper.ps1") }

if (-not $JsonSpec) {
    $SpecFile = Get-ChildItem -Path $DocsPath -Filter 'api.github.com.*.json' -File -ErrorAction SilentlyContinue | Sort-Object -Property Name -Descending | Select-Object -First 1
    if (-not $SpecFile) { throw "No api.github.com.<version>.json OpenAPI file was found in [ $DocsPath ]" }
    $JsonSpec = $SpecFile.FullName
}
if (-not (Test-Path -Path $JsonSpec -PathType Leaf)) { throw "The OpenAPI spec was not found at [ $JsonSpec ]" }

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

#EndRegion  [ Prerequisites ]

#Region     [ Read spec ]

Write-Verbose " - (1/6) - $(Get-Date -Format MM-dd-HH:mm) - Reading the OpenAPI spec [ $JsonSpec ]"

$Spec = [System.IO.File]::ReadAllText($JsonSpec, $Utf8NoBom) | ConvertFrom-Json -AsHashtable -Depth 200
if (-not $Spec.openapi -or -not $Spec.openapi.StartsWith('3.')) { throw "Only OpenAPI 3 specs are supported, found [ $($Spec.openapi) ]" }

$ApiVersion = if ([System.IO.Path]::GetFileName($JsonSpec) -match '(\d{4}-\d{2}-\d{2})') { $Matches[1] } else { [string]$Spec.info.version }
$SchemaCache = @{}

$Models = [System.Collections.Generic.List[object]]::new()
foreach ($Path in @($Spec.paths.Keys)) {
    foreach ($Method in $MethodOrder) {
        if ($Spec.paths[$Path].Contains($Method)) { $Models.Add((Get-OperationModel -Spec $Spec -Path $Path -Method $Method -Cache $SchemaCache)) }
    }
    $Unsupported = @($Spec.paths[$Path].Keys | Where-Object { $_ -notin $MethodOrder -and $_ -notin 'parameters', 'servers', 'summary', 'description' -and $_ -notlike 'x-*' })
    if ($Unsupported.Count) { throw "Path [ $Path ] has operations that are not supported: [ $($Unsupported -join ', ') ]" }
}

#EndRegion  [ Read spec ]

#Region     [ Names ]

Write-Verbose " - (2/6) - $(Get-Date -Format MM-dd-HH:mm) - Creating unique function & alias names"

function Initialize-ModelFunctionName {
    # Names every model, a model in $NoCollapse keeps the un collapsed name (repeated prefix word is not dropped)
    param ([object[]]$ModelList, [System.Collections.Generic.HashSet[string]]$NoCollapse)

    foreach ($Model in $ModelList) {
        $Parts = Get-FunctionNoun -OperationId $Model.OperationId -Method $Model.Method -PrefixOverrides $PrefixOverrides -PrefixKeep $PrefixKeep -StripVerbs $StripVerbs -NoCollapse:$NoCollapse.Contains($Model.OperationId)
        $Name  = "$($VerbMap[$Model.Method])-GitHub$($Parts.Noun)"

        $Overridden = $NameOverrides.ContainsKey($Model.OperationId)
        if ($Overridden) { $Name = $NameOverrides[$Model.OperationId] }

        $Model | Add-Member -NotePropertyName Function -NotePropertyValue $Name -Force
        $Model | Add-Member -NotePropertyName StrippedVerb -NotePropertyValue $Parts.StrippedVerb -Force
        $Model | Add-Member -NotePropertyName Collapsed -NotePropertyValue $Parts.Collapsed -Force
        $Model | Add-Member -NotePropertyName Overridden -NotePropertyValue $Overridden -Force
    }

    # A get & a list operation with the same name: the list operation gets the suffix List
    foreach ($Group in ($ModelList | Group-Object -Property Function | Where-Object { $_.Count -gt 1 })) {
        $Lists = @($Group.Group | Where-Object { $_.Method -eq 'GET' -and $_.StrippedVerb -eq 'list' -and -not $_.Overridden })
        $Gets  = @($Group.Group | Where-Object { $_ -notin $Lists })
        if ($Lists.Count -eq 1 -and $Gets.Count -ge 1) { $Lists[0].Function = "$($Lists[0].Function)List" }
    }
}

foreach ($Model in $Models) { $Model | Add-Member -NotePropertyName CategoryFolder -NotePropertyValue (ConvertTo-PascalCase -Text $Model.Category) }

$NoCollapse = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
Initialize-ModelFunctionName -ModelList $Models -NoCollapse $NoCollapse

# A collapsed name that collides with another name keeps its un collapsed name
$CollapseCollisions = @($Models | Group-Object -Property Function | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Group | Where-Object { $_.Collapsed } })
if ($CollapseCollisions) {
    foreach ($Model in $CollapseCollisions) { [void]$NoCollapse.Add($Model.OperationId) }
    Initialize-ModelFunctionName -ModelList $Models -NoCollapse $NoCollapse
    Write-Warning "Repeated prefix word kept for $($NoCollapse.Count) operation(s) because the collapsed name collided: $(($NoCollapse | Sort-Object) -join ', ')"
}

$Duplicates = @($Models | Group-Object -Property Function | Where-Object { $_.Count -gt 1 })
if ($Duplicates) {
    $Message = ($Duplicates | ForEach-Object { "$($_.Name): $(($_.Group | ForEach-Object { "$($_.Method) $($_.OperationId)" }) -join ' | ')" }) -join "`n"
    throw "Unable to create unique function names, add the operations to `$NameOverrides:`n$Message"
}

foreach ($Model in $Models) {
    if ($Model.Function -cnotmatch '^(Get|New|Set|Remove)-GitHub[A-Z][A-Za-z0-9]*$') { throw "The function name [ $($Model.Function) ] does not match the naming convention" }
    if ($Model.Function.Split('-')[0] -ne $VerbMap[$Model.Method]) { throw "The function [ $($Model.Function) ] does not use the verb of the $($Model.Method) method" }
    $Model | Add-Member -NotePropertyName Alias -NotePropertyValue (Get-FunctionAlias -FunctionName $Model.Function)
}

$Duplicates = @($Models | Group-Object -Property Alias | Where-Object { $_.Count -gt 1 })
if ($Duplicates) { throw "Duplicate aliases: $(($Duplicates | ForEach-Object { "$($_.Name) ($(($_.Group.Function) -join ', '))" }) -join '; ')" }

# Hand written commands & the commands of a clean session can not be used
$CoreCommands   = @($HandWrittenFolders | ForEach-Object { Get-PublicCommandInfo -Path (Join-Path -Path $PublicPath -ChildPath $_) })
$TakenNames     = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
foreach ($Command in $CoreCommands) { [void]$TakenNames.Add($Command.Name); foreach ($Alias in $Command.Aliases) { [void]$TakenNames.Add($Alias) } }
$CoreConflicts = @($Models | Where-Object { $TakenNames.Contains($_.Function) -or $TakenNames.Contains($_.Alias) })
if ($CoreConflicts) { throw "These generated names collide with Public\Core commands: $(($CoreConflicts | ForEach-Object { "$($_.Function)/$($_.Alias)" }) -join ', ')" }

$SessionNames = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
foreach ($Command in (Get-Command -All -ErrorAction SilentlyContinue | Where-Object { $_.ModuleName -ne $ModuleName })) { [void]$SessionNames.Add($Command.Name) }
$SessionConflicts = @($Models | Where-Object { $SessionNames.Contains($_.Function) -or $SessionNames.Contains($_.Alias) })
if ($SessionConflicts) { throw "These generated names collide with existing commands: $(($SessionConflicts | ForEach-Object { "$($_.Function)/$($_.Alias)" }) -join ', ')" }

#EndRegion  [ Names ]

#Region     [ Generate functions ]

Write-Verbose " - (3/6) - $(Get-Date -Format MM-dd-HH:mm) - Generating functions"

$Generated = [System.Collections.Generic.Dictionary[string, string]]::new([System.StringComparer]::OrdinalIgnoreCase)
$Counts = @{ Created = 0; Updated = 0; Unchanged = 0 }

foreach ($Model in $Models) {

    $Parameters = Get-FunctionParameterModels -Model $Model -Spec $Spec -Cache $SchemaCache
    $Model | Add-Member -NotePropertyName ParameterModels -NotePropertyValue $Parameters

    $Source = New-FunctionSource -Model $Model -FunctionName $Model.Function -Alias $Model.Alias -CategoryFolder $Model.CategoryFolder -Parameters $Parameters -ApiVersion $ApiVersion -GitHubPageUri $GitHubPageUri

    $FilePath = Join-Path -Path (Join-Path -Path $PublicPath -ChildPath $Model.CategoryFolder) -ChildPath "$($Model.Function).ps1"
    $Generated.Add($FilePath, $Source)
}

# Files that were generated before but are not generated anymore are moved to the archive
Write-Verbose " - (4/6) - $(Get-Date -Format MM-dd-HH:mm) - Archiving stale files & writing functions"

$Stale = @()
if (Test-Path -Path $PublicPath -PathType Container) {
    $Stale = @(Get-ChildItem -Path $PublicPath -Directory | Where-Object { $HandWrittenFolders -notcontains $_.Name } | ForEach-Object {
        Get-ChildItem -Path $_.FullName -File -Recurse
    } | Where-Object { -not $Generated.ContainsKey($_.FullName) })
}

foreach ($File in $Stale) {
    $Relative   = $File.FullName.Substring($PublicPath.TrimEnd('\', '/').Length).TrimStart('\', '/')
    $Target     = Join-Path -Path $ArchivePath -ChildPath $Relative
    if ($PSCmdlet.ShouldProcess($File.FullName, "Move to $Target")) {
        [void](New-Item -Path (Split-Path -Path $Target -Parent) -ItemType Directory -Force)
        Move-Item -Path $File.FullName -Destination $Target
    }
}

if ($PSCmdlet.ShouldProcess($PublicPath, 'Remove empty category folders')) {
    if (Test-Path -Path $PublicPath -PathType Container) {
        foreach ($Folder in (Get-ChildItem -Path $PublicPath -Directory | Where-Object { $HandWrittenFolders -notcontains $_.Name })) {
            if (-not (Get-ChildItem -Path $Folder.FullName -Force -Recurse -File)) { Remove-Item -Path $Folder.FullName -Recurse -Force }
        }
    }
}

foreach ($FilePath in $Generated.Keys) {
    if ($PSCmdlet.ShouldProcess($FilePath, 'Write function')) { $Counts[(Write-GeneratedFile -Path $FilePath -Text $Generated[$FilePath])]++ }
}

#EndRegion  [ Generate functions ]

#Region     [ Manifest & CSV ]

Write-Verbose " - (5/6) - $(Get-Date -Format MM-dd-HH:mm) - Updating the manifest"

# After writing, every function in Public\**\*.ps1 is exported (generated & hand written)
$AllCommands = if ($WhatIfPreference) {
    @($CoreCommands) + @($Models | ForEach-Object { [PSCustomObject]@{ Name = $_.Function; Aliases = @($_.Alias); File = ''; Folder = '' } })
} else {
    @(Get-PublicCommandInfo -Path $PublicPath)
}

$ExportedFunctions = @(Get-OrdinalSortedItem -Items @($AllCommands | ForEach-Object { $_.Name } | Select-Object -Unique))
$ExportedAliases   = @(Get-OrdinalSortedItem -Items @($AllCommands | ForEach-Object { $_.Aliases } | Where-Object { $_ } | Select-Object -Unique))

$DuplicateFunctions = @($AllCommands | Group-Object -Property Name | Where-Object { $_.Count -gt 1 })
if ($DuplicateFunctions) { throw "Functions are defined more than once in the Public folder: $(($DuplicateFunctions.Name) -join ', ')" }

if ($PSCmdlet.ShouldProcess($ManifestPath, 'Update FunctionsToExport & AliasesToExport')) {
    [void](Update-ManifestExportList -ManifestPath $ManifestPath -Functions $ExportedFunctions -Aliases $ExportedAliases)
}

Write-Verbose " - (6/6) - $(Get-Date -Format MM-dd-HH:mm) - Updating endpoints.csv"

# Examples: the first example script (by name) that uses a function or its alias
$ExampleMap = @{}
if (Test-Path -Path $ExamplesPath -PathType Container) {
    foreach ($Example in (Get-OrdinalSortedItem -Items @(Get-ChildItem -Path $ExamplesPath -Filter '*.ps1' -File) -Key { $_.Name })) {
        foreach ($Match in [regex]::Matches([System.IO.File]::ReadAllText($Example.FullName), '(?<![\w-])[A-Za-z]+-(?:GitHub|GH)[A-Za-z0-9]*')) {
            if (-not $ExampleMap.ContainsKey($Match.Value)) { $ExampleMap[$Match.Value] = $Example.BaseName }
        }
    }
}
$GetExample = { param([string]$Function, [string]$Alias) if ($ExampleMap.ContainsKey($Function)) { $ExampleMap[$Function] } elseif ($Alias -and $ExampleMap.ContainsKey($Alias)) { $ExampleMap[$Alias] } else { '' } }

# Documentation crawl result (produced by build\Compare-GitHubSpec.ps1), blank when it never ran
$DocumentedSet = $null
if (Test-Path -Path $DocsCsvPath -PathType Leaf) {
    $DocumentedSet = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    foreach ($Row in (Import-Csv -Path $DocsCsvPath)) { [void]$DocumentedSet.Add("$($Row.Method.ToUpperInvariant()) $($Row.Path)") }
}

$CsvRows = [System.Collections.Generic.List[object]]::new()

foreach ($Command in (Get-OrdinalSortedItem -Items @($AllCommands | Where-Object { $_.Name -notin $Models.Function }) -Key { $_.Name })) {
    $CsvRows.Add([PSCustomObject][ordered]@{
        Category = 'Internal'; EndpointUri = ''; Method = 'N/A'; Function = $Command.Name
        Example = (& $GetExample $Command.Name ($Command.Aliases | Select-Object -First 1)); Complete = 'Yes'; Notes = ''
        Alias = ($Command.Aliases -join ' '); OperationId = ''; Subcategory = ''; Deprecated = ''; InDocumentation = ''; DocumentationUrl = ''
    })
}

$EndpointRows = foreach ($Model in $Models) {

    $Notes = [System.Collections.Generic.List[string]]::new()
    if ($Model.Deprecated)                  { $Notes.Add('Deprecated') }
    if ($Model.IsUpload)                    { $Notes.Add('Upload endpoint') }
    if ($Model.IsDownload)                  { $Notes.Add('File download') }
    if ($Model.IsBoolean)                   { $Notes.Add('Boolean (204/404)') }
    if ($Model.BodyKind -eq 'Text')         { $Notes.Add('Raw text body') }
    if ($Model.BodyKind -eq 'Json' -and -not $Model.BodyProperties.Count) { $Notes.Add('Body only (no body properties in the spec)') }
    if ($Model.BodyMixed)                   { $Notes.Add('Body can be an array') }
    if ($Model.IgnoredBody)                { $Notes.Add('Spec request body on a GET ignored') }
    if ($Model.GitHubCloudOnly)             { $Notes.Add('GitHub Cloud only') }
    if (-not $Model.EnabledForGitHubApps)   { $Notes.Add('Not enabled for GitHub Apps') }

    [PSCustomObject][ordered]@{
        Category        = $Model.CategoryFolder
        EndpointUri     = $Model.Path
        Method          = $Model.Method
        Function        = $Model.Function
        Example         = (& $GetExample $Model.Function $Model.Alias)
        Complete        = 'Yes'
        Notes           = ($Notes -join '; ')
        Alias           = $Model.Alias
        OperationId     = $Model.OperationId
        Subcategory     = $Model.Subcategory
        Deprecated      = $(if ($Model.Deprecated) { 'Yes' } else { 'No' })
        InDocumentation = $(if ($null -eq $DocumentedSet) { '' } elseif ($DocumentedSet.Contains("$($Model.Method) $($Model.Path)")) { 'Yes' } else { 'No' })
        DocumentationUrl = $(Add-ApiVersionToUrl -Url $Model.DocsUrl -ApiVersion $ApiVersion)
    }
}

foreach ($Row in (Get-OrdinalSortedItem -Items @($EndpointRows) -Key { "$($_.Category)|$($_.EndpointUri)|$($_.Method)" })) { $CsvRows.Add($Row) }

if ($PSCmdlet.ShouldProcess($CsvPath, 'Update endpoints.csv')) {
    # Written with LF line endings on every platform so that the generated file is identical on Windows, Linux, & macOS
    $CsvText = (@($CsvRows | ConvertTo-Csv -NoTypeInformation -UseQuotes AsNeeded) -join "`n") + "`n"
    [void](Write-GeneratedFile -Path $CsvPath -Text $CsvText)
}

#EndRegion  [ Manifest & CSV ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

$WriteCount = @($Models | Where-Object { $_.Method -ne 'GET' }).Count
Write-Output "Generated [ $($Models.Count) ] functions ([ $WriteCount ] write) across [ $(@($Models.CategoryFolder | Select-Object -Unique).Count) ] categories, [ $($Counts.Created) ] created, [ $($Counts.Updated) ] updated, [ $($Counts.Unchanged) ] unchanged, [ $($Stale.Count) ] archived, [ $(@($CoreCommands).Count) ] hand written commands"
