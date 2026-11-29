<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Test-NamingConvention.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-11-22
        EMAIL:   celerium@Celerium.org

    TODO:

.SYNOPSIS
    Validates the naming conventions of every PowerShell file in the project

.DESCRIPTION
    The Test-NamingConvention.ps1 script parses every .ps1 file (AST, nothing is executed) in the
    Celerium.GitHub, build, tests, & examples folders and reports violations of these rules:

        Function        Verb-Noun with an approved verb (Get-Verb) and a PascalCase noun
        Parameter       PascalCase
        Variable        every variable is PascalCase after a scope qualifier (Script:, Global:, ...) is removed.
                        Automatic & preference variables ($_, $PSItem, $true, $PSBoundParameters, $env:*,
                        $TestDrive, $ErrorActionPreference ...) are exempt. The exempt list is built from
                        the variables of a clean runspace plus a list of known automatic variables.
                        Loop variables like $i or $k are violations, use $Index or $Key
        Alias           commands must be called by their full name, a command that resolves to an alias
                        (%, ?, gci, ls, select, ...) is a violation

    The script works on Windows PowerShell 5.1 & PowerShell 7+. It exits with 1 when there are violations
    (or returns them with -PassThru, which is how the Pester tests use it)

.PARAMETER Path
    Folders or files to scan

    Default value: Celerium.GitHub, build, tests, & examples of the repository

.PARAMETER PassThru
    Returns the violation objects & does not exit with 1

.PARAMETER MaxOutput
    The number of violations that are printed (the summary always has the totals)

    Default value: 200

.EXAMPLE
    .\Test-NamingConvention.ps1

    Scans the project, prints the violations, & exits with 1 when there are any

.EXAMPLE
    $Violations = .\Test-NamingConvention.ps1 -Path .\examples -PassThru

    Returns the violations of the examples folder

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
#Requires -Version 5.1

#Region     [ Parameters ]

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingWriteHost', '', Justification = 'Build script that reports to the console')]
[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [string[]]$Path,

    [Parameter(Mandatory = $false)]
    [switch]$PassThru,

    [Parameter(Mandatory = $false)]
    [ValidateRange(0, 100000)]
    [int]$MaxOutput = 200
)

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath = Split-Path -Path $PSScriptRoot -Parent

if (-not $Path) {
    $Path = foreach ($Folder in 'Celerium.GitHub', 'build', 'tests', 'examples') { Join-Path -Path $RootPath -ChildPath $Folder }
}

# Files that are copies of other content & are not project code
$SkipPattern = '[\\/](Archive|Cache|Celerium\.GitHub[\\/]\d+\.\d+\.\d+|_site)[\\/]'

# Variables that are exempt: the variables of a clean runspace plus the known automatic variables
$ExemptVariables = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)

$CleanShell = [powershell]::Create()
try {
    foreach ($Name in $CleanShell.AddScript('Get-Variable | ForEach-Object { $_.Name }').Invoke()) { [void]$ExemptVariables.Add([string]$Name) }
}
finally { $CleanShell.Dispose() }

foreach ($Name in '_', 'PSItem', 'args', 'input', 'this', 'Matches', 'LASTEXITCODE', 'IsWindows', 'IsLinux', 'IsMacOS', 'IsCoreCLR',
                  'PSScriptRoot', 'PSCommandPath', 'PSBoundParameters', 'MyInvocation', 'PSCmdlet', 'TestDrive', 'TestRegistry',
                  'true', 'false', 'null', 'ExecutionContext', 'Host', 'Error', 'foreach', 'switch', 'PSEdition', 'PSVersionTable',
                  'ErrorActionPreference', 'WarningPreference', 'VerbosePreference', 'DebugPreference', 'InformationPreference',
                  'ProgressPreference', 'ConfirmPreference', 'WhatIfPreference', 'PSDefaultParameterValues', 'OutputEncoding',
                  'PSCulture', 'PSUICulture', 'PSHOME', 'HOME', 'PID', 'PWD', 'PROFILE', 'ShellId', 'StackTrace', 'NestedPromptLevel',
                  'Event', 'EventArgs', 'EventSubscriber', 'Sender', 'SourceEventArgs', 'SourceArgs', 'PSSenderInfo', 'PSEmailServer',
                  'PSSessionOption', 'PSSessionApplicationName', 'PSSessionConfigurationName', 'ConsoleFileName', 'MaximumHistoryCount',
                  'IsCoreCLR', 'EnabledExperimentalFeatures', 'PSNativeCommandArgumentPassing', 'PSNativeCommandUseErrorActionPreference',
                  'PSStyle', 'PSModuleAutoLoadingPreference', 'PSDebugContext', 'LogCommandHealthEvent', 'LogEngineHealthEvent') {
    [void]$ExemptVariables.Add($Name)
}

# Scope qualifiers that can prefix a variable name, any other prefix is a PSDrive such as env:
$ScopeQualifiers    = 'global', 'script', 'local', 'private', 'using', 'variable'

$ApprovedVerbs = [System.Collections.Generic.HashSet[string]]::new([string[]]@(Get-Verb | ForEach-Object { $_.Verb }), [System.StringComparer]::OrdinalIgnoreCase)

$PascalPattern = '^[A-Z][A-Za-z0-9]*$'

$Files = foreach ($Item in $Path) {
    if (Test-Path -Path $Item -PathType Leaf) { Get-Item -Path $Item }
    elseif (Test-Path -Path $Item -PathType Container) { Get-ChildItem -Path $Item -Filter '*.ps1' -Recurse -File }
    else { Write-Warning "[ $Item ] was not found" }
}
$Files = @($Files | Where-Object { $_.FullName -notmatch $SkipPattern } | Sort-Object -Property FullName -Unique)

#EndRegion  [ Prerequisites ]

#Region     [ Scan ]

$Violations     = [System.Collections.Generic.List[object]]::new()
$AliasCache     = @{}

function Add-Violation {
    param ([string]$File, [int]$Line, [string]$Rule, [string]$Name, [string]$Message)

    $RelativePath = if ($File.StartsWith($RootPath)) { $File.Substring($RootPath.Length).TrimStart('\', '/') } else { $File }
    $Violations.Add([pscustomobject]@{ File = $RelativePath; Line = $Line; Rule = $Rule; Name = $Name; Message = $Message })
}

foreach ($File in $Files) {

    $Tokens = $null
    $ParseErrors = $null
    $Ast = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$Tokens, [ref]$ParseErrors)

    foreach ($ParseError in $ParseErrors) { Add-Violation -File $File.FullName -Line $ParseError.Extent.StartLineNumber -Rule 'ParseError' -Name '' -Message $ParseError.Message }

    $Nodes = $Ast.FindAll({
        param($Node)
        $Node -is [System.Management.Automation.Language.FunctionDefinitionAst] -or
        $Node -is [System.Management.Automation.Language.ParameterAst] -or
        $Node -is [System.Management.Automation.Language.VariableExpressionAst] -or
        $Node -is [System.Management.Automation.Language.CommandAst]
    }, $true)

    foreach ($Node in $Nodes) {

        switch ($Node.GetType().Name) {

            'FunctionDefinitionAst' {
                $Name = $Node.Name
                if ($Name -match '^(?<Verb>[A-Za-z]+)-(?<Noun>.+)$') {
                    # -cnotmatch overwrites $Matches, the groups are copied first
                    $Verb = $Matches['Verb']
                    $Noun = $Matches['Noun']
                    if (-not $ApprovedVerbs.Contains($Verb)) { Add-Violation -File $File.FullName -Line $Node.Extent.StartLineNumber -Rule 'FunctionVerb' -Name $Name -Message "The verb [ $Verb ] is not approved" }
                    elseif ($Verb -cnotmatch $PascalPattern) { Add-Violation -File $File.FullName -Line $Node.Extent.StartLineNumber -Rule 'FunctionName' -Name $Name -Message 'The verb is not PascalCase' }
                    if ($Noun -cnotmatch $PascalPattern) { Add-Violation -File $File.FullName -Line $Node.Extent.StartLineNumber -Rule 'FunctionName' -Name $Name -Message 'The noun is not PascalCase' }
                }
                else { Add-Violation -File $File.FullName -Line $Node.Extent.StartLineNumber -Rule 'FunctionName' -Name $Name -Message 'The function name is not Verb-Noun' }
            }

            'ParameterAst' {
                $Name = $Node.Name.VariablePath.UserPath
                if ($Name -cnotmatch $PascalPattern) { Add-Violation -File $File.FullName -Line $Node.Extent.StartLineNumber -Rule 'ParameterName' -Name $Name -Message 'The parameter is not PascalCase' }
            }

            'VariableExpressionAst' {
                $Name = $Node.VariablePath.UserPath

                if ($Name -match '^(?<Qualifier>[^:]+):(?<Rest>.*)$') {
                    $Qualifier  = $Matches['Qualifier']
                    $Rest       = $Matches['Rest']
                    if ($Qualifier -in $ScopeQualifiers)    { $Name = $Rest }
                    else                                    { continue }    # Env: & any other PSDrive is not a variable
                }
                if (-not $Name -or $ExemptVariables.Contains($Name)) { continue }

                if ($Name -cnotmatch $PascalPattern) { Add-Violation -File $File.FullName -Line $Node.Extent.StartLineNumber -Rule 'VariableName' -Name $Name -Message 'The variable is not PascalCase' }
            }

            'CommandAst' {
                $Name = $Node.GetCommandName()
                if (-not $Name) { continue }

                if (-not $AliasCache.ContainsKey($Name)) {
                    $Found = Get-Command -Name $Name -ErrorAction SilentlyContinue | Select-Object -First 1
                    $AliasCache[$Name] = if ($Found -and $Found.CommandType -eq 'Alias') { $Found.Definition } else { '' }
                }
                if ($AliasCache[$Name]) { Add-Violation -File $File.FullName -Line $Node.Extent.StartLineNumber -Rule 'AliasUsage' -Name $Name -Message "Use the full command name [ $($AliasCache[$Name]) ]" }
            }

        }

    }

}

#EndRegion  [ Scan ]

#Region     [ Report ]

$ViolationList = @($Violations | Sort-Object -Property File, Line)

if ($PassThru) {
    $ViolationList
    return
}

Write-Host "Scanned [ $($Files.Count) ] files"

if ($ViolationList.Count) {

    $ViolationList | Select-Object -First $MaxOutput | ForEach-Object { Write-Host ("{0}:{1} [{2}] {3} - {4}" -f $_.File, $_.Line, $_.Rule, $_.Name, $_.Message) }
    if ($ViolationList.Count -gt $MaxOutput) { Write-Host "... and $($ViolationList.Count - $MaxOutput) more" }

    Write-Host ''
    Write-Host 'Violations by rule'
    Write-Host ($ViolationList | Group-Object -Property Rule | Sort-Object -Property Count -Descending | Select-Object -Property Count, Name | Format-Table -AutoSize | Out-String)

    Write-Error "[ $($ViolationList.Count) ] naming convention violations in [ $(@($ViolationList.File | Select-Object -Unique).Count) ] files" -ErrorAction Continue

}
else { Write-Host 'No naming convention violations' -ForegroundColor Green }

#EndRegion  [ Report ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

if ($ViolationList.Count) { exit 1 }
