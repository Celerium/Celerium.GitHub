<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Test-EndpointCoverage.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-11-22
        EMAIL:   celerium@Celerium.org

    TODO:

.SYNOPSIS
    Validates docs\endpoints.csv & the module manifest against the OpenAPI spec

.DESCRIPTION
    The Test-EndpointCoverage.ps1 script is an offline consistency check that CI runs. It parses the
    OpenAPI spec (docs\api.github.com.<ApiVersion>.json), docs\endpoints.csv, the module manifest, &
    the files of the module and reports:

        - spec operations that are missing from the CSV (by OperationId, method, & path)
        - CSV rows that are not in the spec
        - duplicate OperationIds, function names, & aliases in the CSV
        - Complete = Yes rows whose function file is missing from Celerium.GitHub\Public
        - functions in the manifest FunctionsToExport that are not in the CSV (& the reverse)
        - aliases in the manifest AliasesToExport that are not in the CSV (& the reverse)

    The script exits with 1 when a problem was found (or returns the problems with -PassThru)

.PARAMETER ModuleName
    The name of the module

    Default value: Celerium.GitHub

.PARAMETER ApiVersion
    The API version of the spec

    Default value: 2026-03-10

.PARAMETER SpecPath
    Path to the OpenAPI spec

    Default value: docs\api.github.com.<ApiVersion>.json

.PARAMETER CsvPath
    Path to the tracking CSV

    Default value: docs\endpoints.csv

.PARAMETER PassThru
    Returns the problem objects & does not exit with 1

.EXAMPLE
    .\Test-EndpointCoverage.ps1

    Validates the CSV & the manifest against the spec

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

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingWriteHost', '', Justification = 'Build script that reports to the console')]
[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.GitHub',

    [Parameter(Mandatory = $false)]
    [ValidatePattern('^\d{4}-\d{2}-\d{2}$')]
    [string]$ApiVersion = '2026-03-10',

    [Parameter(Mandatory = $false)]
    [string]$SpecPath,

    [Parameter(Mandatory = $false)]
    [string]$CsvPath,

    [Parameter(Mandatory = $false)]
    [switch]$PassThru
)

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath   = Split-Path -Path $PSScriptRoot -Parent
$DocsPath   = Join-Path -Path $RootPath -ChildPath 'docs'
$ModulePath = Join-Path -Path $RootPath -ChildPath $ModuleName

if (-not $SpecPath) { $SpecPath = Join-Path -Path $DocsPath -ChildPath "api.github.com.$ApiVersion.json" }
if (-not $CsvPath)  { $CsvPath  = Join-Path -Path $DocsPath -ChildPath 'endpoints.csv' }

$Problems = [System.Collections.Generic.List[object]]::new()

function Add-Problem {
    param ([string]$Check, [string]$Item, [string]$Message)
    $Problems.Add([pscustomobject]@{ Check = $Check; Item = $Item; Message = $Message })
}

function Get-NormalizedKey {
    param ([string]$Method, [string]$Path)
    '{0} {1}' -f $Method.ToUpper(), (($Path.TrimEnd('/') -replace '\{[^}]+\}', '{}'))
}

#EndRegion  [ Prerequisites ]

#Region     [ Checks ]

try {

    foreach ($Item in $SpecPath, $CsvPath) { if (-not (Test-Path -Path $Item -PathType Leaf)) { throw "[ $Item ] was not found" } }

    $Spec       = [System.IO.File]::ReadAllText($SpecPath) | ConvertFrom-Json -Depth 100
    $Rows       = @(Import-Csv -Path $CsvPath)
    $Manifest   = Import-PowerShellDataFile -Path (Join-Path -Path $ModulePath -ChildPath "$ModuleName.psd1")

    $ApiRows        = @($Rows | Where-Object { $_.EndpointUri })
    $InternalRows   = @($Rows | Where-Object { -not $_.EndpointUri })

    # Spec operations
    $SpecOperations = foreach ($PathItem in $Spec.paths.PSObject.Properties) {
        foreach ($Method in 'get', 'put', 'post', 'delete', 'options', 'head', 'patch', 'trace') {
            $Operation = $PathItem.Value.PSObject.Properties[$Method]
            if ($Operation) { [pscustomobject]@{ OperationId = [string]$Operation.Value.operationId; Method = $Method.ToUpper(); Path = $PathItem.Name; Key = Get-NormalizedKey -Method $Method -Path $PathItem.Name } }
        }
    }
    $SpecOperations = @($SpecOperations)

    # (1) Spec <-> CSV
    $CsvByKey = @{}
    foreach ($Row in $ApiRows) { $CsvByKey[(Get-NormalizedKey -Method $Row.Method -Path $Row.EndpointUri)] = $Row }
    $SpecByKey = @{}
    foreach ($Operation in $SpecOperations) { $SpecByKey[$Operation.Key] = $Operation }

    foreach ($Operation in $SpecOperations) {
        if (-not $CsvByKey.ContainsKey($Operation.Key)) { Add-Problem -Check 'SpecOperationMissingInCsv' -Item "$($Operation.Method) $($Operation.Path)" -Message "OperationId [ $($Operation.OperationId) ] is not in the CSV" }
    }
    foreach ($Row in $ApiRows) {
        if (-not $SpecByKey.ContainsKey((Get-NormalizedKey -Method $Row.Method -Path $Row.EndpointUri))) { Add-Problem -Check 'CsvRowNotInSpec' -Item "$($Row.Method) $($Row.EndpointUri)" -Message "[ $($Row.Function) ] is not an operation of the spec" }
    }
    if ($ApiRows.Count -ne $SpecOperations.Count) { Add-Problem -Check 'OperationCount' -Item '' -Message "The spec has [ $($SpecOperations.Count) ] operations & the CSV has [ $($ApiRows.Count) ] endpoint rows" }

    # (2) Duplicates
    foreach ($Column in 'Function', 'Alias', 'OperationId') {
        if ($Rows.Count -and $Rows[0].PSObject.Properties.Name -contains $Column) {
            @($Rows | Where-Object { $_.$Column } | Group-Object -Property $Column | Where-Object { $_.Count -gt 1 }) | ForEach-Object { Add-Problem -Check "Duplicate$Column" -Item $_.Name -Message "Used by [ $($_.Count) ] rows" }
        }
        else { Add-Problem -Check 'CsvColumn' -Item $Column -Message "The CSV has no [ $Column ] column" }
    }

    # (3) Files
    $PublicFiles = @{}
    foreach ($File in (Get-ChildItem -Path (Join-Path -Path $ModulePath -ChildPath 'Public') -Filter '*.ps1' -Recurse -File)) { $PublicFiles[$File.BaseName] = $File.FullName }

    foreach ($Row in $Rows | Where-Object { $_.Complete -eq 'Yes' -and $_.Function }) {
        if (-not $PublicFiles.ContainsKey($Row.Function)) { Add-Problem -Check 'FunctionFileMissing' -Item $Row.Function -Message 'Complete = Yes but there is no file under Public' }
    }

    # (4) Manifest
    $ExportedFunctions  = @($Manifest.FunctionsToExport)
    $ExportedAliases    = @($Manifest.AliasesToExport)

    if ($ExportedFunctions -contains '*') { Add-Problem -Check 'ManifestFunctions' -Item '*' -Message 'FunctionsToExport must be an explicit list' }
    else {
        $CsvFunctions = @($Rows | Where-Object { $_.Function -and $_.Complete -eq 'Yes' } | ForEach-Object { $_.Function })
        foreach ($Name in $CsvFunctions | Where-Object { $_ -notin $ExportedFunctions }) { Add-Problem -Check 'ManifestFunctions' -Item $Name -Message 'In the CSV but not in FunctionsToExport' }
        foreach ($Name in $ExportedFunctions | Where-Object { $_ -notin $CsvFunctions }) { Add-Problem -Check 'ManifestFunctions' -Item $Name -Message 'In FunctionsToExport but not in the CSV' }
    }

    if ($ExportedAliases -contains '*') { Add-Problem -Check 'ManifestAliases' -Item '*' -Message 'AliasesToExport must be an explicit list' }
    elseif ($Rows.Count -and $Rows[0].PSObject.Properties.Name -contains 'Alias') {
        $CsvAliases = @($Rows | Where-Object { $_.Alias -and $_.Complete -eq 'Yes' } | ForEach-Object { $_.Alias })
        foreach ($Name in $CsvAliases | Where-Object { $_ -notin $ExportedAliases }) { Add-Problem -Check 'ManifestAliases' -Item $Name -Message 'In the CSV but not in AliasesToExport' }
        foreach ($Name in $ExportedAliases | Where-Object { $_ -notin $CsvAliases }) { Add-Problem -Check 'ManifestAliases' -Item $Name -Message 'In AliasesToExport but not in the CSV' }
    }

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Checks ]

#Region     [ Report ]

if ($PassThru) { $Problems; return }

Write-Host "Spec operations [ $($SpecOperations.Count) ] | CSV endpoint rows [ $($ApiRows.Count) ] | internal rows [ $($InternalRows.Count) ] | exported functions [ $($ExportedFunctions.Count) ] | exported aliases [ $($ExportedAliases.Count) ]"

if ($Problems.Count) {
    $Problems | Select-Object -First 100 | ForEach-Object { Write-Host ("[{0}] {1} - {2}" -f $_.Check, $_.Item, $_.Message) }
    if ($Problems.Count -gt 100) { Write-Host "... and $($Problems.Count - 100) more" }
    Write-Host ($Problems | Group-Object -Property Check | Select-Object -Property Count, Name | Format-Table -AutoSize | Out-String)
    Write-Error "[ $($Problems.Count) ] endpoint coverage problems" -ErrorAction Continue
}
else { Write-Host 'The CSV, the manifest, & the spec are consistent' -ForegroundColor Green }

#EndRegion  [ Report ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

if ($Problems.Count) { exit 1 }
