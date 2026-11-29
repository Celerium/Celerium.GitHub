<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Invoke-PesterTests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2023-04-1
        EMAIL:   celerium@Celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Invoke Pester tests against all functions in a module

.DESCRIPTION
    Invoke Pester tests against all functions in a module

    The tests never need network access or credentials. Tests tagged 'Live' make real
    requests to api.github.com and are excluded by default

    Results are written as NUnit XML (build\<ModuleName>_<BuildTarget>_Results.xml) and as a markdown
    summary. When the GITHUB_STEP_SUMMARY environment variable exists (GitHub Actions) the
    summary is appended to it. The script exits with 1 when any test, block, or container fails,
    so it can be used directly as a CI step

.PARAMETER ModuleName
    The name of the local module to import

    Default value: Celerium.GitHub

.PARAMETER Version
    The version of the local module to import

    Default value: the ModuleVersion of the source manifest

.PARAMETER Path
    One or more test files or folders to run

    Default value: the tests folder of the repository

.PARAMETER IncludeTag
    Tags to run tests against

.PARAMETER ExcludeTag
    Tags associated to test to skip

    Default value: Live, Online

    The 'Live' tests make real requests against api.github.com and require the GITHUB_TOKEN
    environment variable. The 'Online' tests require the GitHub pages documentation to be published

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.PARAMETER Output
    How detailed should the pester output be

    Default value: Normal

    Allowed values:
        'Detailed', 'Diagnostic', 'Minimal', 'None', 'Normal'

.PARAMETER ResultPath
    Where the NUnit XML result file is written

    Default value: build\<ModuleName>_<BuildTarget>_Results.xml

.PARAMETER SummaryPath
    Where the markdown summary is written. The summary is also appended to GITHUB_STEP_SUMMARY
    when that environment variable is set

    Default value: build\<ModuleName>_<BuildTarget>_Summary.md

.EXAMPLE
    .\Invoke-PesterTests -ModuleName Celerium.GitHub -Version 2.0.0

    Runs various pester tests against all functions in the module
    and outputs the results to the console.

    An XML of the tests is also output to the build directory

.EXAMPLE
    .\Invoke-PesterTests -Version 2.0.0 -Path .\tests\Build -Output Detailed

    Runs only the build tests

.EXAMPLE
    $env:GITHUB_TOKEN = Read-Host 'Token'
    .\Invoke-PesterTests -Version 2.0.0 -Path .\tests\Live -ExcludeTag @() -IncludeTag Live

    Runs the opt-in live tests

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
#Requires -Version 5.1

#Region     [ Parameters ]

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.GitHub',

    [Parameter(Mandatory=$false)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$false)]
    [string[]]$Path,

    [Parameter(Mandatory=$false)]
    [string[]]$IncludeTag = @(),

    [Parameter(Mandatory=$false)]
    [string[]]$ExcludeTag = @('Live', 'Online'),

    [Parameter(Mandatory=$false)]
    [ValidateSet('built','notBuilt')]
    [string]$BuildTarget = 'notBuilt',

    [Parameter(Mandatory=$false)]
    [ValidateSet('Detailed', 'Diagnostic', 'Minimal', 'None', 'Normal')]
    [string]$Output = 'Normal',

    [Parameter(Mandatory=$false)]
    [string]$ResultPath,

    [Parameter(Mandatory=$false)]
    [string]$SummaryPath
)

#EndRegion  [ Parameters ]

#Region     [ Prerequisites ]

try {

    # Not a #Requires statement because that prevents the exit code from reaching the caller when run with -File
    Import-Module -Name Pester -MinimumVersion 6.2.0 -ErrorAction Stop

    $RootPath   = Split-Path -Path $PSScriptRoot -Parent
    $BuildPath  = Join-Path -Path $RootPath -ChildPath 'build'

    if (-not $Path) { $Path = @(Join-Path -Path $RootPath -ChildPath 'tests') }

    if (-not $Version) {
        $Version = (Import-PowerShellDataFile -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath $ModuleName) -ChildPath "$ModuleName.psd1")).ModuleVersion
    }

    if (-not $ResultPath)   { $ResultPath   = Join-Path -Path $BuildPath -ChildPath "$($ModuleName)_$($BuildTarget)_Results.xml" }
    if (-not $SummaryPath)  { $SummaryPath  = Join-Path -Path $BuildPath -ChildPath "$($ModuleName)_$($BuildTarget)_Summary.md" }

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Prerequisites ]

#Region     [ Pester Configuration ]

$PesterContainerParams = @{
    'ModuleName'        = $ModuleName;
    'Version'           = $Version;
    'BuildTarget'       = $BuildTarget
}
    $PesterContainer = New-PesterContainer -Path $Path -Data $PesterContainerParams

$PesterOptions = @{

    Run = @{
        Container = $PesterContainer
        PassThru = $true
    }

    Filter = @{
        Tag = $IncludeTag
        ExcludeTag = $ExcludeTag
    }

    TestResult = @{
        Enabled = $true
        OutputFormat = 'NUnitXml'
        OutputPath = $ResultPath
        OutputEncoding = 'UTF8'
    }

    Should = @{
        ErrorAction = 'Continue'
    }

    Output = @{
        Verbosity = $Output
    }

}

    $PesterConfiguration = New-PesterConfiguration -Hashtable $PesterOptions

#EndRegion  [ Pester Configuration ]

#Region     [ Pester Invoke ]

$PesterResults = Invoke-Pester -Configuration $PesterConfiguration
    Set-Variable -Name Invoke_PesterResults -Value $PesterResults -Scope Global -Force

#EndRegion  [ Pester Invoke ]

#Region     [ Summary ]

$Failed = $PesterResults.FailedCount -gt 0 -or $PesterResults.FailedContainersCount -gt 0 -or $PesterResults.FailedBlocksCount -gt 0
$Status = if ($Failed) { 'FAILED' } else { 'PASSED' }

$SummaryLines = [System.Collections.Generic.List[string]]::new()
$SummaryLines.Add("### Pester - $ModuleName $Version ($BuildTarget) - $Status")
$SummaryLines.Add('')
$SummaryLines.Add("Platform: $([System.Runtime.InteropServices.RuntimeInformation]::OSDescription) / PowerShell $($PSVersionTable.PSVersion) ($PSEdition)")
$SummaryLines.Add('')
$SummaryLines.Add('| Passed | Failed | Skipped | Inconclusive | Not run | Total | Failed containers | Duration |')
$SummaryLines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|')
$SummaryLines.Add("| $($PesterResults.PassedCount) | $($PesterResults.FailedCount) | $($PesterResults.SkippedCount) | $($PesterResults.InconclusiveCount) | $($PesterResults.NotRunCount) | $($PesterResults.TotalCount) | $($PesterResults.FailedContainersCount) | $([math]::Round($PesterResults.Duration.TotalSeconds, 1))s |")

$FailedTests = @($PesterResults.Failed)
if ($FailedTests.Count) {
    $SummaryLines.Add('')
    $SummaryLines.Add("<details open><summary>Failed tests ($($FailedTests.Count), first 50 shown)</summary>")
    $SummaryLines.Add('')
    foreach ($Test in ($FailedTests | Select-Object -First 50)) {
        $Message = "$($Test.ErrorRecord.Exception.Message)" -replace '\s+', ' '
        if ($Message.Length -gt 300) { $Message = $Message.Substring(0, 300) + '...' }
        $SummaryLines.Add("- ``$($Test.ExpandedPath)``: $($Message -replace '[|<>]', ' ')")
    }
    $SummaryLines.Add('')
    $SummaryLines.Add('</details>')
}

foreach ($ContainerResult in @($PesterResults.Containers | Where-Object { $_.Result -eq 'Failed' -and -not $_.Blocks.Count })) {
    $SummaryLines.Add("- Container failed: ``$($ContainerResult.Item)``")
}

$SummaryText = ($SummaryLines -join "`n") + "`n"

try {
    [System.IO.File]::WriteAllText($SummaryPath, $SummaryText, [System.Text.UTF8Encoding]::new($false))
    if ($env:GITHUB_STEP_SUMMARY) { [System.IO.File]::AppendAllText($env:GITHUB_STEP_SUMMARY, $SummaryText + "`n") }
}
catch { Write-Warning "The summary could not be written: $($_.Exception.Message)" }

#EndRegion  [ Summary ]

# Fail the calling process (CI) when any test or container fails
if ($Failed) { exit 1 }
