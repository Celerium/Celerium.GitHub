<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Compare-GitHubSpec.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-11-21
        EMAIL:   celerium@Celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Compares the endpoints of the OpenAPI spec with the endpoints in the public GitHub REST API documentation

.DESCRIPTION
    The Compare-GitHubSpec.ps1 script crawls the public GitHub REST documentation & compares the
    endpoints (method & path) that are documented with the endpoints in the pinned OpenAPI spec
    (docs\api.github.com.<ApiVersion>.json) that drives the generated functions.

    How the documentation is crawled:
        1. https://docs.github.com/api/pagelist/en/free-pro-team@latest lists every documentation page.
           The pages that match /en/rest/<category>/<subcategory> are the REST pages. Pages about
           the API itself (about, using, authentication, & guides) are skipped, they have no endpoints.
        2. https://docs.github.com/api/article/body?pathname=<page> returns the markdown of a page.
           Endpoints appear as a fenced block that holds a single line such as GET /repos/{owner}/{repo}.
        3. Each page states the API version that is used by its examples (X-GitHub-Api-Version: 2026-03-10),
           that value is recorded as DocsApiVersion.

    The crawl is polite: it is sequential with a delay between requests, retries with backoff, & every
    raw response is cached in build\Cache (gitignored) so a re-run does not hit the site again.
    CI does not crawl, only the scheduled spec-check workflow does.

    Paths are compared case sensitively after the names of the {placeholders} are ignored, so
    /repos/{owner}/{repo} equals /repos/{org}/{name}.

    Outputs:
        docs\DocumentationEndpoints.csv     Method,Path,DocsPage,DocsApiVersion (sorted, stable)
        docs\EndpointDiscrepancies.md       counts, spec only endpoints, documentation only endpoints
        (optional) docs\endpoints.csv       the InDocumentation & DocumentationUrl columns with -UpdateEndpointsCsv

    The spec drives the implementation. The documentation is only used to spot operations that the
    spec has not caught up with (documentation only) or operations that are not documented (spec only).

.PARAMETER SpecPath
    Path to the OpenAPI spec

    Default value: docs\api.github.com.<ApiVersion>.json

.PARAMETER ApiVersion
    The API version of the spec

    Default value: 2026-03-10

.PARAMETER OutputPath
    The folder where the CSV & the markdown report are written

    Default value: the docs folder of the repository

.PARAMETER CachePath
    The folder where raw documentation responses are cached

    Default value: build\Cache

.PARAMETER Refresh
    Ignores the cache & downloads every page again

.PARAMETER OfflineOnly
    Never use the network, only the cache is used. Fails when the cache is empty

.PARAMETER MaxCacheAgeHours
    How old a cached page may be before it is downloaded again

    Default value: 168 (7 days)

.PARAMETER DelayMilliseconds
    Delay between requests to the documentation site

    Default value: 250

.PARAMETER UpdateEndpointsCsv
    Fills the InDocumentation & DocumentationUrl columns of docs\endpoints.csv (a Yes/No per row)

.PARAMETER FailOnDifference
    Exits with 1 when there are documentation only endpoints (a new operation that the spec is missing)

.EXAMPLE
    .\Compare-GitHubSpec.ps1 -Verbose

    Crawls the documentation (or uses the cache) & writes docs\DocumentationEndpoints.csv & docs\EndpointDiscrepancies.md

.EXAMPLE
    .\Compare-GitHubSpec.ps1 -OfflineOnly

    Rebuilds the reports from the cached pages

.INPUTS
    N/A

.OUTPUTS
    PSCustomObject

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 7.0

#Region     [ Parameters ]

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSReviewUnusedParameter', '', Justification = 'The parameters are used by the nested functions')]
[CmdletBinding(SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$SpecPath,

        [Parameter(Mandatory = $false)]
        [ValidatePattern('^\d{4}-\d{2}-\d{2}$')]
        [string]$ApiVersion = '2026-03-10',

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$OutputPath,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$CachePath,

        [Parameter(Mandatory = $false)]
        [switch]$Refresh,

        [Parameter(Mandatory = $false)]
        [switch]$OfflineOnly,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 100000)]
        [int]$MaxCacheAgeHours = 168,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 60000)]
        [int]$DelayMilliseconds = 250,

        [Parameter(Mandatory = $false)]
        [switch]$UpdateEndpointsCsv,

        [Parameter(Mandatory = $false)]
        [switch]$FailOnDifference
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath   = Split-Path -Path $PSScriptRoot -Parent
$DocsPath   = Join-Path -Path $RootPath -ChildPath 'docs'

if (-not $OutputPath)   { $OutputPath   = $DocsPath }
if (-not $SpecPath)     { $SpecPath     = Join-Path -Path $DocsPath -ChildPath "api.github.com.$ApiVersion.json" }
if (-not $CachePath)    { $CachePath    = Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath 'Cache' }

$DocsHost       = 'https://docs.github.com'
$PageListUri    = "$DocsHost/api/pagelist/en/free-pro-team@latest"
$Utf8NoBom      = [System.Text.UTF8Encoding]::new($false)
$ExcludedGroups = 'about-the-rest-api', 'using-the-rest-api', 'authentication', 'guides', 'quickstart', 'openapi'
$HttpMethods    = 'get', 'put', 'post', 'delete', 'options', 'head', 'patch', 'trace'

function Get-NormalizedKey {
    # Placeholder names are ignored so that {owner} equals {org}
    param ([string]$Method, [string]$Path)
    '{0} {1}' -f $Method.ToUpper(), (($Path.TrimEnd('/') -replace '\{[^}]+\}', '{}'))
}

function Get-CachedContent {
    # Returns the content of a documentation URL, from the cache when possible
    param ([string]$Uri, [string]$CacheFile)

    $Fresh = (Test-Path -Path $CacheFile -PathType Leaf) -and -not $Refresh -and
             ((Get-Date) - (Get-Item -Path $CacheFile).LastWriteTime).TotalHours -lt $MaxCacheAgeHours

    if ($Fresh -or ($OfflineOnly -and (Test-Path -Path $CacheFile -PathType Leaf))) { return [System.IO.File]::ReadAllText($CacheFile) }
    if ($OfflineOnly) { return $null }

    $Attempt = 0
    while ($true) {
        $Attempt++
        try {
            $Response = Invoke-WebRequest -Uri $Uri -Headers @{ 'User-Agent' = 'Celerium.GitHub-build (spec comparison)' } -TimeoutSec 60 -ErrorAction Stop
            [System.IO.File]::WriteAllText($CacheFile, [string]$Response.Content, $Utf8NoBom)
            Start-Sleep -Milliseconds $DelayMilliseconds
            return [string]$Response.Content
        }
        catch {
            $StatusCode = [int]$_.Exception.Response.StatusCode
            if ($StatusCode -eq 404) { return $null }
            if ($Attempt -ge 5) { throw "Failed to get [ $Uri ] after $Attempt attempts: $($_.Exception.Message)" }
            $Wait = [math]::Min(60, [math]::Pow(2, $Attempt))
            Write-Warning "[ $Uri ] failed ($StatusCode), retrying in $Wait seconds"
            Start-Sleep -Seconds $Wait
        }
    }
}

#EndRegion  [ Prerequisites ]

#Region     [ Spec Operations ]

try {

    if (-not (Test-Path -Path $SpecPath -PathType Leaf)) { throw "The spec [ $SpecPath ] was not found, run build\Get-GitHubSpec.ps1" }

    Write-Verbose " - (1/4) - $(Get-Date -Format MM-dd-HH:mm) - Reading the spec"

    $Spec = [System.IO.File]::ReadAllText($SpecPath) | ConvertFrom-Json -Depth 100

    $SpecOperations = [System.Collections.Generic.List[object]]::new()
    foreach ($PathItem in $Spec.paths.PSObject.Properties) {
        foreach ($Method in $HttpMethods) {
            $Operation = $PathItem.Value.PSObject.Properties[$Method]
            if (-not $Operation) { continue }
            $Github = $Operation.Value.'x-github'
            $SpecOperations.Add([pscustomobject]@{
                Key             = Get-NormalizedKey -Method $Method -Path $PathItem.Name
                Method          = $Method.ToUpper()
                Path            = $PathItem.Name
                OperationId     = [string]$Operation.Value.operationId
                Category        = [string]$Github.category
                Subcategory     = [string]$Github.subcategory
                Deprecated      = [bool]$Operation.Value.deprecated
            })
        }
    }

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Spec Operations ]

#Region     [ Documentation Crawl ]

try {

    New-Item -Path (Join-Path -Path $CachePath -ChildPath 'docs') -ItemType Directory -Force -WhatIf:$false > $null

    Write-Verbose " - (2/4) - $(Get-Date -Format MM-dd-HH:mm) - Getting the documentation page list"

    $PageListText = Get-CachedContent -Uri $PageListUri -CacheFile (Join-Path -Path $CachePath -ChildPath 'pagelist.txt')
    if (-not $PageListText) { throw 'The documentation page list is not available (empty cache & -OfflineOnly, or the site is unreachable)' }

    $Pages = @($PageListText -split "\r?\n" | Where-Object { $_ -match '^/en/rest/(?<Group>[^/]+)/(?<Page>[^/]+)$' -and $Matches['Group'] -notin $ExcludedGroups } | Sort-Object -Unique)
    if (-not $Pages.Count) { throw 'No REST documentation pages were found in the page list' }

    Write-Verbose " - (3/4) - $(Get-Date -Format MM-dd-HH:mm) - Crawling [ $($Pages.Count) ] pages"

    $DocsOperations = [System.Collections.Generic.List[object]]::new()
    $PageFailures   = [System.Collections.Generic.List[string]]::new()
    $VersionCounts  = @{}
    $Count          = 0

    foreach ($Page in $Pages) {

        $Count++
        $CacheFile = Join-Path -Path (Join-Path -Path $CachePath -ChildPath 'docs') -ChildPath (($Page.TrimStart('/') -replace '/', '__') + '.md')
        $Body = Get-CachedContent -Uri "$DocsHost/api/article/body?pathname=$Page" -CacheFile $CacheFile

        if (-not $Body) { $PageFailures.Add($Page); continue }
        if ($Count % 25 -eq 0) { Write-Verbose " -       - $(Get-Date -Format MM-dd-HH:mm) - [ $Count / $($Pages.Count) ] pages" }

        $PageVersion = ''
        if ($Body -match 'X-GitHub-Api-Version:\s*(?<Version>\d{4}-\d{2}-\d{2})') { $PageVersion = $Matches['Version'] }
        $VersionCounts[$PageVersion] = 1 + [int]$VersionCounts[$PageVersion]

        foreach ($Match in [regex]::Matches($Body, '(?m)^(?<Method>GET|POST|PUT|PATCH|DELETE|HEAD|OPTIONS) (?<Path>/\S*)[ \t]*\r?$')) {
            $DocsOperations.Add([pscustomobject]@{
                Key             = Get-NormalizedKey -Method $Match.Groups['Method'].Value -Path $Match.Groups['Path'].Value
                Method          = $Match.Groups['Method'].Value
                Path            = $Match.Groups['Path'].Value
                DocsPage        = $Page
                DocsApiVersion  = $PageVersion
            })
        }

    }

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Documentation Crawl ]

#Region     [ Compare ]

Write-Verbose " - (4/4) - $(Get-Date -Format MM-dd-HH:mm) - Comparing & writing the reports"

# An operation can be listed on more than one page, the first page (sorted) wins
$DocsUnique = @($DocsOperations | Sort-Object -Property Method, Path, DocsPage | Group-Object -Property Key | ForEach-Object { $_.Group[0] })

$SpecKeys   = [System.Collections.Generic.HashSet[string]]::new([string[]]@($SpecOperations.Key))
$DocsKeys   = [System.Collections.Generic.HashSet[string]]::new([string[]]@($DocsUnique.Key))

$Matched    = @($SpecOperations | Where-Object { $DocsKeys.Contains($_.Key) })
$SpecOnly   = @($SpecOperations | Where-Object { -not $DocsKeys.Contains($_.Key) } | Sort-Object -Property Path, Method)
$DocsOnly   = @($DocsUnique | Where-Object { -not $SpecKeys.Contains($_.Key) } | Sort-Object -Property Path, Method)

$ObservedVersions = @($VersionCounts.Keys | Where-Object { $_ } | Sort-Object)
$DocsVersionText  = if ($ObservedVersions.Count) { ($ObservedVersions | ForEach-Object { "$_ ($($VersionCounts[$_]) pages)" }) -join ', ' } else { 'not found' }

$Result = [pscustomobject]@{
    SpecOperations      = $SpecOperations.Count
    DocsOperations      = $DocsUnique.Count
    DocsPagesCrawled    = $Pages.Count - $PageFailures.Count
    DocsPagesFailed     = $PageFailures.Count
    Matched             = $Matched.Count
    SpecOnly            = $SpecOnly.Count
    DocsOnly            = $DocsOnly.Count
    DocsApiVersion      = $ObservedVersions -join ', '
    SpecApiVersion      = $ApiVersion
}

#EndRegion  [ Compare ]

#Region     [ Reports ]

if ($PSCmdlet.ShouldProcess($OutputPath, 'Write DocumentationEndpoints.csv & EndpointDiscrepancies.md')) {

    # CSV with stable ordering & LF line endings
    $CsvRows = $DocsUnique | Sort-Object -Property Path, Method | Select-Object -Property Method, Path, DocsPage, DocsApiVersion
    $CsvText = (($CsvRows | ConvertTo-Csv -NoTypeInformation) -join "`n") + "`n"
    [System.IO.File]::WriteAllText((Join-Path -Path $OutputPath -ChildPath 'DocumentationEndpoints.csv'), $CsvText, $Utf8NoBom)

    $Lines = [System.Collections.Generic.List[string]]::new()
    $Lines.Add('---')
    $Lines.Add('title: Endpoint Discrepancies')
    $Lines.Add('parent: Home')
    $Lines.Add('nav_order: 4')
    $Lines.Add('---')
    $Lines.Add('')
    $Lines.Add('# Endpoint discrepancies: OpenAPI spec vs documentation')
    $Lines.Add('')
    $Lines.Add("Generated by ``build/Compare-GitHubSpec.ps1`` on $((Get-Date).ToUniversalTime().ToString('yyyy-MM-dd HH:mm')) UTC")
    $Lines.Add('')
    $Lines.Add('The functions of this module are generated from the **OpenAPI spec** (the source of truth). The public documentation is crawled only to spot operations the spec has not caught up with (documentation only) or operations that are not documented (spec only). Neither list changes the generated functions.')
    $Lines.Add('')
    $Lines.Add('## Summary')
    $Lines.Add('')
    $Lines.Add('| Item | Value |')
    $Lines.Add('|---|---|')
    $Lines.Add("| Spec | ``$([System.IO.Path]::GetFileName($SpecPath))`` (OpenAPI $($Spec.openapi), API version $ApiVersion) |")
    $Lines.Add("| Documentation API version observed | $DocsVersionText |")
    $Lines.Add("| Documentation pages crawled | $($Pages.Count - $PageFailures.Count) of $($Pages.Count) REST pages |")
    $Lines.Add("| Operations in the spec | $($SpecOperations.Count) |")
    $Lines.Add("| Operations in the documentation | $($DocsUnique.Count) |")
    $Lines.Add("| Matched | $($Matched.Count) |")
    $Lines.Add("| Spec only (not documented) | $($SpecOnly.Count) |")
    $Lines.Add("| Documentation only (not in the spec) | $($DocsOnly.Count) |")
    $Lines.Add('')

    $Lines.Add("## Spec only ($($SpecOnly.Count))")
    $Lines.Add('')
    if ($SpecOnly.Count) {
        $Lines.Add('Operations in the spec that no crawled documentation page lists. They still have a generated function.')
        $Lines.Add('')
        $Lines.Add('| Method | Path | OperationId | Category | Deprecated |')
        $Lines.Add('|---|---|---|---|---|')
        foreach ($Item in $SpecOnly) { $Lines.Add("| $($Item.Method) | ``$($Item.Path)`` | $($Item.OperationId) | $($Item.Category)/$($Item.Subcategory) | $(if ($Item.Deprecated) { 'Yes' } else { 'No' }) |") }
    }
    else { $Lines.Add('None') }
    $Lines.Add('')

    $Lines.Add("## Documentation only ($($DocsOnly.Count))")
    $Lines.Add('')
    if ($DocsOnly.Count) {
        $Lines.Add('Endpoints that the documentation lists but the pinned spec does not contain. They have no generated function; use `Invoke-GitHubRequest` for them until the spec is updated.')
        $Lines.Add('')
        $Lines.Add('| Method | Path | Documentation page | Docs API version |')
        $Lines.Add('|---|---|---|---|')
        foreach ($Item in $DocsOnly) { $Lines.Add("| $($Item.Method) | ``$($Item.Path)`` | $($Item.DocsPage) | $($Item.DocsApiVersion) |") }
    }
    else { $Lines.Add('None') }
    $Lines.Add('')

    if ($PageFailures.Count) {
        $Lines.Add("## Pages that could not be read ($($PageFailures.Count))")
        $Lines.Add('')
        foreach ($Item in $PageFailures) { $Lines.Add("- $Item") }
        $Lines.Add('')
    }

    [System.IO.File]::WriteAllText((Join-Path -Path $OutputPath -ChildPath 'EndpointDiscrepancies.md'), (($Lines -join "`n").TrimEnd() + "`n"), $Utf8NoBom)

}

if ($UpdateEndpointsCsv -and $PSCmdlet.ShouldProcess('docs\endpoints.csv', 'Update InDocumentation & DocumentationUrl')) {

    $EndpointsPath = Join-Path -Path $DocsPath -ChildPath 'endpoints.csv'
    if (-not (Test-Path -Path $EndpointsPath -PathType Leaf)) { Write-Warning "[ $EndpointsPath ] was not found, nothing was updated" }
    else {

        $DocsByKey = @{}
        foreach ($Item in $DocsUnique) { $DocsByKey[$Item.Key] = $Item }

        $Rows = @(Import-Csv -Path $EndpointsPath)
        foreach ($Row in $Rows) {
            foreach ($Column in 'InDocumentation', 'DocumentationUrl') {
                if ($Row.PSObject.Properties.Name -notcontains $Column) { $Row | Add-Member -NotePropertyName $Column -NotePropertyValue '' }
            }
            if (-not $Row.EndpointUri -or $Row.Method -notin 'GET', 'POST', 'PUT', 'PATCH', 'DELETE') { continue }
            $Hit = $DocsByKey[(Get-NormalizedKey -Method $Row.Method -Path $Row.EndpointUri)]
            $Row | Add-Member -NotePropertyName InDocumentation -NotePropertyValue $(if ($Hit) { 'Yes' } else { 'No' }) -Force
            if ($Hit) { $Row | Add-Member -NotePropertyName DocumentationUrl -NotePropertyValue "$DocsHost$($Hit.DocsPage)?apiVersion=$ApiVersion" -Force }
        }

        # Only the two columns are changed, every other column is written back as it was read
        $CsvText = (($Rows | ConvertTo-Csv -NoTypeInformation) -join "`n") + "`n"
        [System.IO.File]::WriteAllText($EndpointsPath, $CsvText, $Utf8NoBom)

    }

}

#EndRegion  [ Reports ]

$Result

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

if ($FailOnDifference -and $DocsOnly.Count) {
    Write-Error "[ $($DocsOnly.Count) ] documented endpoints are not in the spec" -ErrorAction Continue
    exit 1
}
