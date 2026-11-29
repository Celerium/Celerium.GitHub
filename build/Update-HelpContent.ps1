function Get-OrdinalSortedItem {
    # Culture independent sort (identical on every OS & PowerShell edition) so the generated docs are byte identical everywhere
    param (
        [Parameter(ValueFromPipeline = $true)]
        [object[]]$InputObject,
        [string]$Property
    )

    begin   { $Entries = [System.Collections.Generic.List[object]]::new() }
    process {
        foreach ($Item in $InputObject) {
            $Entries.Add([PSCustomObject]@{ Key = $(if ($Property) { [string]$Item.$Property } else { [string]$Item }); Index = $Entries.Count; Item = $Item })
        }
    }
    end {
        $Entries.Sort([System.Comparison[object]] {
            param($Left, $Right)
            $Result = [string]::CompareOrdinal($Left.Key, $Right.Key)
            if ($Result -ne 0) { $Result } else { $Left.Index.CompareTo($Right.Index) }
        })
        foreach ($Entry in $Entries) { $Entry.Item }
    }
}

function Update-HelpContent {
<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Update-HelpContent.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2022-11-26
        EMAIL:   celerium@celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Updates or creates markdown help files

.DESCRIPTION
    The Update-HelpContent script updates or creates the markdown help files that are used by
    GitHub pages (just-the-docs theme).

    The markdown documents created contain metadata that GitHub pages directly use
    to build its entire documentation structure\site.

    The help files are created with the Microsoft.PowerShell.PlatyPS module (the successor of the
    legacy platyPS module) which works on Windows, Linux, & macOS. PlatyPS 1.0.3 needs about 30
    milliseconds per command, so the ~1,300 commands of the module take about a minute. No cab files
    are created & no external (MAML) help is created, the comment based help in the functions is the help

        - docs\site\index.md                    - The commands page with every category
        - docs\site\<Category>\index.md         - One page per category (a table of its commands)
        - docs\site\<Category>\<Command>.md     - One page per command
        - docs\index.md                         - The home page, a copy of README.md with front matter
        - docs\TrackingCSV.md                   - The table of docs\endpoints.csv

    The category of a command is the folder it lives in under Celerium.GitHub\Public (Core for the
    hand written commands). Command pages are excluded from the side navigation (nav_exclude) because
    ~1,300 navigation entries would be rendered into every page, they are reached through the
    category pages, the breadcrumbs, & the search

    The output is deterministic (no dates) so running the script twice changes nothing & CI can detect
    stale documentation with git diff. Pages of commands that no longer exist are removed from
    docs\site (the folder is fully generated)

.PARAMETER ModuleName
    The name of the module to generate help documents for

    Example: Celerium.GitHub

.PARAMETER HelpDocsPath
    Location to store the markdown help docs

    All markdown help docs should be located outside the module folder.
    Reference:
        Yes - "Celerium.GitHub\docs"
        NO  - "Celerium.GitHub\Celerium.GitHub\docs"

    Example: "C:\Celerium\Projects\Celerium.GitHub\docs"

.PARAMETER CsvFilePath
    Location where the tracking CSV is located including the CSV file name

    The tracking CSV should be located in "Celerium.GitHub\docs"
    Reference:
        Yes - "Celerium.GitHub\docs\endpoints.csv"
        NO  - "Celerium.GitHub\Celerium.GitHub\docs\endpoints.csv"

    Example: "C:\Celerium\Projects\Celerium.GitHub\docs\endpoints.csv"

.PARAMETER GithubPageUri
    Base url of the modules github pages

    Example: "https://celerium.github.io/Celerium.GitHub"

.PARAMETER ModulePath
    Path of the module manifest to document

    Default value: Celerium.GitHub\Celerium.GitHub.psd1 of the repository (the source module)

.PARAMETER ShowHelpDocs
    Opens the directory with the HelpDocs when completed

.EXAMPLE
    Update-HelpContent -ModuleName Celerium.GitHub -HelpDocsPath "C:\Celerium\Projects\Celerium.GitHub\docs" -CsvFilePath "C:\Celerium\Projects\Celerium.GitHub\docs\endpoints.csv" -GithubPageUri "https://celerium.github.io/Celerium.GitHub"

    Updates the markdown docs

.EXAMPLE
    Update-HelpContent -ModuleName Celerium.GitHub -HelpDocsPath "C:\Celerium\Projects\Celerium.GitHub\docs" -CsvFilePath "C:\Celerium\Projects\Celerium.GitHub\docs\endpoints.csv" -GithubPageUri "https://celerium.github.io/Celerium.GitHub" -Verbose

    Updates the markdown docs

    Progress information is sent to the console while the script is running.

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

#Region  [ Parameters ]

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'Only called by Invoke-HelpContent.ps1 which supports ShouldProcess')]
[CmdletBinding()]
param(
        [Parameter(Mandatory=$true)]
        [ValidateNotNullOrEmpty()]
        [string]$ModuleName,

        [Parameter(Mandatory=$true)]
        [ValidateNotNullOrEmpty()]
        [string]$HelpDocsPath,

        [Parameter(Mandatory=$true)]
        [ValidateNotNullOrEmpty()]
        [string]$CsvFilePath,

        [Parameter(Mandatory=$true)]
        [ValidateNotNullOrEmpty()]
        [string]$GithubPageUri,

        [Parameter(Mandatory=$false)]
        [string]$ModulePath,

        [Parameter(Mandatory=$false)]
        [switch]$ShowHelpDocs
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm) - [ $($PSCmdlet.ParameterSetName) ]"
Write-Verbose ''

Write-Verbose " - (1/4) - $(Get-Date -Format MM-dd-HH:mm) - Configuring prerequisites"

#Region     [ Prerequisites ]

$StartDate = Get-Date

$HelpDocsPath   = $HelpDocsPath.TrimEnd('/', '\')
$GithubPageUri  = $GithubPageUri.TrimEnd('/', '\')

$TempFolder         = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "$ModuleName-help-$([guid]::NewGuid().ToString('N'))"
$SiteStructureFolder= Join-Path -Path $HelpDocsPath -ChildPath 'site'

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

function Write-DocFile {
    # Help files are written without a BOM & with LF line endings so that Jekyll can read the front matter
    # and the files are identical on Windows, Linux, & macOS
    param ([string]$Path, [string]$Content)

    $Content = ($Content -replace "`r`n", "`n").TrimEnd("`n") + "`n"
    [System.IO.File]::WriteAllText($Path, $Content, $Utf8NoBom)
}

function Format-CommandPage {
    # Cleans up a markdown page that was created by Microsoft.PowerShell.PlatyPS
    param ([string]$Content, [string[]]$Aliases)

    $Content = $Content -replace "`r`n", "`n"

    # The date changes with every run, it is removed so that only real changes show up in a diff
    $Content = $Content -replace '(?m)^ms\.date: .*\n', ''

    # The aliases of the command replace the placeholder
    $AliasText = if ($Aliases.Count) { ($Aliases | ForEach-Object { "  - $_" }) -join "`n" } else { '  - None' }
    $Content = $Content.Replace('  {{Insert list of aliases}}', $AliasText)

    # The first line of each example is the code of the example
    $Content = [regex]::Replace($Content, '(?m)^(### EXAMPLE \d+\n\n)(?!```)(.+)$', "`$1``````powershell`n`$2`n``````")

    # Descriptions from the OpenAPI spec can contain {{ or {% which Liquid (Jekyll) would try to run
    $FrontMatterEnd = $Content.IndexOf("`n---`n", 3)
    if ($FrontMatterEnd -gt 0) {
        $Split = $FrontMatterEnd + 5
        $Content = $Content.Substring(0, $Split) + "{% raw %}`n" + $Content.Substring($Split).TrimEnd("`n") + "`n{% endraw %}`n"
    }

    return $Content
}

function ConvertTo-TableCell {
    param ([string]$Text)
    return (($Text -replace '\r?\n', ' ') -replace '\|', '\|').Trim()
}

Try{

    if (Get-Module -Name Microsoft.PowerShell.PlatyPS -ListAvailable -Verbose:$false) {
        Import-Module -Name Microsoft.PowerShell.PlatyPS -RequiredVersion 1.0.3 -Verbose:$false
    }
    else{
        throw "The Microsoft.PowerShell.PlatyPS module was not found, run build\Install-Prerequisites.ps1"
    }

    $RootPath = Split-Path -Path $PSScriptRoot -Parent
    if (-not $ModulePath) { $ModulePath = Join-Path -Path (Join-Path -Path $RootPath -ChildPath $ModuleName) -ChildPath "$ModuleName.psd1" }

        if (Test-Path -Path $ModulePath ) {

            $PublicPath = Join-Path -Path (Split-Path -Path $ModulePath -Parent) -ChildPath 'Public'

            if (Test-Path -Path $PublicPath -PathType Container) {

                # Source layout: every public file is dot-sourced into a lightweight module so that each command keeps its own
                # script file. Importing the real module loads all ~1,300 functions as one script & PlatyPS then needs
                # about 0.75 seconds per command to find the help in that huge script (30 ms per command with separate files)
                $PublicFiles = @(Get-ChildItem -Path $PublicPath -Filter '*.ps1' -Recurse -File | Get-OrdinalSortedItem -Property FullName | ForEach-Object { $_.FullName })

                if (Get-Module -Name $ModuleName) { Remove-Module -Name $ModuleName -Force -Verbose:$false }

                $LoaderScript = {
                    param ([string[]]$Files)
                    foreach ($File in $Files) { . $File }
                    Export-ModuleMember -Function '*' -Alias '*'
                }
                New-Module -Name $ModuleName -ScriptBlock $LoaderScript -ArgumentList (,$PublicFiles) | Import-Module -Verbose:$false -Global

            }
            else {
                Import-Module -Name $ModulePath -Force -Verbose:$false
            }

            $Commands = @(Get-Command -Module $ModuleName -ErrorAction Stop | Where-Object {$_.CommandType -eq 'Function'} | Get-OrdinalSortedItem -Property Name)
        }
        else{
            throw "The [ $ModuleName ] module was not found at [ $ModulePath ]"
        }

    if ( (Test-Path -Path $CsvFilePath -PathType Leaf) -eq $false ) {
        throw "The required CSV file was not found at [ $CsvFilePath ]"
    }
    else{
        $CSV = @(Import-Csv -Path $CsvFilePath)
    }

    foreach ($Folder in $HelpDocsPath, $TempFolder, $SiteStructureFolder) {
        if ( (Test-Path -Path $Folder -PathType Container) -eq $false ) {
            New-Item -Path $Folder -ItemType Directory > $null
        }
    }

}
Catch{
    Write-Error $_
    exit 1
}

# Lookups by function name are much faster than filtering the CSV for each of the ~1,300 commands
$CsvByFunction = @{}
foreach ($Row in $CSV) { if ($Row.Function) { $CsvByFunction[$Row.Function] = $Row } }

$AliasesByCommand = @{}
foreach ($Alias in (Get-Alias | Where-Object { $_.ModuleName -eq $ModuleName })) {
    if (-not $AliasesByCommand.ContainsKey($Alias.Definition)) { $AliasesByCommand[$Alias.Definition] = [System.Collections.Generic.List[string]]::new() }
    $AliasesByCommand[$Alias.Definition].Add($Alias.Name)
}

#EndRegion     [ Prerequisites ]

Write-Verbose " - (2/4) - $(Get-Date -Format MM-dd-HH:mm) - Regenerating [ $( ($Commands | Measure-Object).Count) ] help documents"

#Region     [ Command Help ]

$CategoryCommands   = @{}
$ExpectedFiles      = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
$Count              = 0

ForEach ( $Cmdlet in $Commands ) {

    $Count++
    if ($Count % 200 -eq 0) { Write-Verbose " -       - $(Get-Date -Format MM-dd-HH:mm) - [ $Count / $($Commands.Count) ] commands" }

    $CsvData = $CsvByFunction[$Cmdlet.Name]

    # The category is the folder under Public, a built module has no files so the CSV category is used
    $Category = ''
    $SourceFile = if ($Cmdlet.ScriptBlock -and $Cmdlet.ScriptBlock.File) { [string]$Cmdlet.ScriptBlock.File } else { '' }
    if ($SourceFile -match '[\\/]Public[\\/](?<Category>[^\\/]+)[\\/][^\\/]+\.ps1$') { $Category = $Matches['Category'] }
    if (-not $Category -and $CsvData -and $CsvData.Category) { $Category = [string]$CsvData.Category }
    if (-not $Category) { $Category = 'Core' }

    $Method     = if ($CsvData -and $CsvData.Method -and $CsvData.Method -ne 'N/A') { [string]$CsvData.Method } else { '' }
    $Endpoint   = if ($CsvData) { [string]$CsvData.EndpointUri } else { '' }

    $CategoryPath = Join-Path -Path $SiteStructureFolder -ChildPath $Category
        if ( (Test-Path -Path $CategoryPath -PathType Container) -eq $false ) {
            New-Item -Path $CategoryPath -ItemType Directory > $null
        }

    # The values are cast to strings, a PSObject wrapped string is written to the front matter as an object
    $NewMetadata = @{
        'title'         = [string]$Cmdlet.Name
        'parent'        = [string]$Category
        'grand_parent'  = 'Commands'
        'nav_exclude'   = 'true'
    }

    $Params = @{
        CommandInfo     = $Cmdlet
        OutputFolder    = $TempFolder
        Metadata        = $NewMetadata
        HelpUri         = "$GithubPageUri/site/$Category/$($Cmdlet.Name).html"
        Force           = $true
    }
    $TempPage = New-MarkdownCommandHelp @Params

    $Aliases = if ($AliasesByCommand.ContainsKey($Cmdlet.Name)) { @($AliasesByCommand[$Cmdlet.Name] | Get-OrdinalSortedItem) } else { @() }

    $PageText = Format-CommandPage -Content ([System.IO.File]::ReadAllText($TempPage.FullName)) -Aliases $Aliases
    $PagePath = Join-Path -Path $CategoryPath -ChildPath "$($Cmdlet.Name).md"
    Write-DocFile -Path $PagePath -Content $PageText
    [void]$ExpectedFiles.Add($PagePath)

    $Synopsis = ''
    if ($PageText -match '(?s)## SYNOPSIS\n\n(?<Synopsis>.*?)\n\n## ') { $Synopsis = ($Matches['Synopsis'] -split "`n")[0] }

    if (-not $CategoryCommands.ContainsKey($Category)) { $CategoryCommands[$Category] = [System.Collections.Generic.List[object]]::new() }
    $CategoryCommands[$Category].Add([pscustomobject]@{
        Name        = $Cmdlet.Name
        Alias       = $Aliases -join ', '
        Method      = $Method
        Endpoint    = $Endpoint
        Synopsis    = $Synopsis
    })

}

#EndRegion  [ Command Help ]

Write-Verbose " - (3/4) - $(Get-Date -Format MM-dd-HH:mm) - Regenerating category pages & GitHub pages structure"

#Region     [ Category & Site Pages ]

$CategoryNumber = 0
foreach ($Category in ($CategoryCommands.Keys | Get-OrdinalSortedItem)) {

    $CategoryNumber++
    $CategoryPath   = Join-Path -Path $SiteStructureFolder -ChildPath $Category
    $CategoryList   = @($CategoryCommands[$Category] | Get-OrdinalSortedItem -Property Name)

    $MethodSummary  = ($CategoryList | Where-Object { $_.Method } | Group-Object -Property Method | Get-OrdinalSortedItem -Property Name | ForEach-Object { "$($_.Name) $($_.Count)" }) -join ', '

    $Rows = foreach ($Item in $CategoryList) {
        "| [$($Item.Name)]($($Item.Name).md) | $(ConvertTo-TableCell $Item.Alias) | $($Item.Method) | $(if ($Item.Endpoint) { '`' + $Item.Endpoint + '`' }) | $(ConvertTo-TableCell $Item.Synopsis) |"
    }

    $IndexContents = @"
---
title: $Category
parent: Commands
has_children: true
nav_order: $CategoryNumber
---

# $Category

{: .highlight }
$($CategoryList.Count) commands$(if ($MethodSummary) { " ($MethodSummary)" }). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use ``-WhatIf`` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
$($Rows -join "`n")

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/$ModuleName/blob/main/.github/CONTRIBUTING.md)
"@
    $IndexPath = Join-Path -Path $CategoryPath -ChildPath 'index.md'
    Write-DocFile -Path $IndexPath -Content $IndexContents
    [void]$ExpectedFiles.Add($IndexPath)

}

    $SiteRows = foreach ($Category in ($CategoryCommands.Keys | Get-OrdinalSortedItem)) { "| [$Category]($Category/index.md) | $($CategoryCommands[$Category].Count) |" }

    $SiteIndex = @"
---
title: Commands
parent: Home
has_children: true
nav_order: 3
---

# Commands

Every operation of the GitHub REST API (version 2026-03-10) has one command. The commands are grouped by the category of the GitHub documentation. The ``Core`` category holds the hand written commands (authentication, configuration, & ``Invoke-GitHubRequest``)

{: .note }
Command pages are not listed in the side navigation, open a category below or use the search

| Category | Commands |
|----------|----------|
$($SiteRows -join "`n")
"@
    $SiteIndexPath = Join-Path -Path $SiteStructureFolder -ChildPath 'index.md'
    Write-DocFile -Path $SiteIndexPath -Content $SiteIndex
    [void]$ExpectedFiles.Add($SiteIndexPath)

    # Everything under docs\site is generated, pages of commands that no longer exist are removed
    $Stale = @(Get-ChildItem -Path $SiteStructureFolder -Filter '*.md' -Recurse -File | Where-Object { -not $ExpectedFiles.Contains($_.FullName) })
    foreach ($File in $Stale) { Remove-Item -Path $File.FullName -Force }
    if ($Stale.Count) { Write-Verbose " -       - $(Get-Date -Format MM-dd-HH:mm) - Removed [ $($Stale.Count) ] obsolete pages" }
    foreach ($Folder in (Get-ChildItem -Path $SiteStructureFolder -Directory)) {
        if (-not (Get-ChildItem -Path $Folder.FullName -Force)) { Remove-Item -Path $Folder.FullName -Force }
    }

#EndRegion  [ Category & Site Pages ]

Write-Verbose " - (4/4) - $(Get-Date -Format MM-dd-HH:mm) - Regenerating the home & tracking pages"

#Region     [ Home & Tracking ]

    #Sync the GitHub pages home page with the README
    $ReadmePath = Join-Path -Path $RootPath -ChildPath 'README.md'
    if (Test-Path -Path $ReadmePath -PathType Leaf) {

        $HomeFrontMatter = @"
---
Module Name: $ModuleName
online version: https://github.com/Celerium/$ModuleName
title: Home
has_children: true
layout: default
nav_order: 1
---


"@
        Write-DocFile -Path (Join-Path -Path $HelpDocsPath -ChildPath 'index.md') -Content ($HomeFrontMatter + [System.IO.File]::ReadAllText($ReadmePath))

    }

    #Sync the tracking page table with the CSV
    $TrackingPath = Join-Path -Path $HelpDocsPath -ChildPath 'TrackingCSV.md'

    $TrackingHead = @"
---
title: Tracking CSV
parent: Home
nav_order: 2
---

# Tracking CSV

The tracking CSV lists every operation of the GitHub OpenAPI spec & the command that implements it. It is generated by ``build/New-PublicFunctions.ps1`` (do not edit it by hand) & the command pages, the category pages, & the table below are generated from it by ``build/Invoke-HelpContent.ps1``.

{: .warning }
Download the CSV from the link below rather than viewing the table, the table has more than a thousand rows.

[Tracking CSV](https://github.com/Celerium/$ModuleName/blob/main/docs/endpoints.csv)

---

## CSV markdown table

"@

    $TrackingColumns = @('Category', 'EndpointUri', 'Method', 'Function', 'Alias', 'Complete', 'InDocumentation', 'Notes')
    $TableRows = foreach ($Row in $CSV) {
        '|' + (($TrackingColumns | ForEach-Object { $Value = if ($Row.PSObject.Properties.Name -contains $_) { [string]$Row.$_ } else { '' }; $Value -replace '\|', '\|' }) -join '|') + '|'
    }

    $TrackingTable = @('|' + ($TrackingColumns -join '|') + '|', '|' + (($TrackingColumns | ForEach-Object { '---' }) -join '|') + '|') + @($TableRows)
    Write-DocFile -Path $TrackingPath -Content ($TrackingHead + ($TrackingTable -join "`n"))

#EndRegion  [ Home & Tracking ]

Remove-Item -Path $TempFolder -Recurse -Force

if (Get-Module -Name $ModuleName) {
    Remove-Module -Name $ModuleName -Force -Verbose:$false
}

#Open File Explorer to show doc output
if ($ShowHelpDocs) {
    Invoke-Item $HelpDocsPath
}

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

}
