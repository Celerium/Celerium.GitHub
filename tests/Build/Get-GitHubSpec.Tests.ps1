<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Get-GitHubSpec.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for build\Get-GitHubSpec.ps1

.DESCRIPTION
    Pester tests for the spec download script. The tests never use the network, they use the
    -ReferencePath parameter with small fixture specs written to TestDrive

    The script needs PowerShell 7+ & calls exit, so it is always run in a child pwsh process
    (the tests are skipped when pwsh is not available)

.PARAMETER ModuleName
    The name of the local module to import

    Default value: Celerium.GitHub

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.EXAMPLE
    Invoke-Pester -Path .\Get-GitHubSpec.Tests.ps1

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
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

#Region     [ Parameters ]

#Available in Discovery & Run
[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.GitHub',

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$true)]
    [ValidateSet('built','notBuilt')]
    [string]$BuildTarget
)

#EndRegion  [ Parameters ]

#Region     [ Prerequisites ]

    BeforeDiscovery{
        $PesterTestName = (Get-Item -Path $PSCommandPath).Name
        $Pwsh = Get-Command -Name pwsh -ErrorAction SilentlyContinue
        $HasPwsh = [bool]$Pwsh
    }

    BeforeAll {

        $TestsPath = $PSScriptRoot
        while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
        . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

        $GetScript  = Join-Path -Path (Join-Path -Path (Get-TestRootPath) -ChildPath 'build') -ChildPath 'Get-GitHubSpec.ps1'
        $PwshPath   = (Get-Command -Name pwsh -ErrorAction SilentlyContinue).Source

        function New-SpecFile {
            param ([string]$Name, [string[]]$Operation = @('get', 'post'), [string]$OpenApi = '3.0.3', [string]$Raw)

            $FilePath = Join-Path -Path $TestDrive -ChildPath $Name
            if ($Raw) { [System.IO.File]::WriteAllText($FilePath, $Raw) ; return $FilePath }

            $PathItem = [ordered]@{}
            foreach ($Method in $Operation) { $PathItem[$Method] = @{ operationId = "repos/$Method-thing"; summary = 'x' } }
            $Spec = [ordered]@{ openapi = $OpenApi; info = @{ title = 'x'; version = '1.0.0' }; paths = @{ '/things/{id}' = $PathItem } }
            [System.IO.File]::WriteAllText($FilePath, ($Spec | ConvertTo-Json -Depth 10))
            return $FilePath
        }

        function Invoke-GetScript {
            # Runs the script in a child process & returns the exit code & the result object
            param ([string[]]$Argument)

            $Command = "& '$GetScript' $($Argument -join ' ') | ConvertTo-Json -Depth 5 -Compress"
            $Run  = Invoke-TestChildProcess -FilePath $PwshPath -ArgumentList '-NoProfile', '-Command', $Command
            $Json = @($Run.Output | Where-Object { $_.StartsWith('{') }) | Select-Object -Last 1

            [pscustomobject]@{ ExitCode = $Run.ExitCode; Result = $(if ($Json) { $Json | ConvertFrom-Json }); Text = $Run.Text }
        }

    }

#EndRegion  [ Prerequisites ]

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" -Tag 'Build' -Skip:(-not $HasPwsh) {

    Context 'Get-GitHubSpec.ps1' {

        It 'Should exist' {
            $GetScript | Should -Exist
        }

        It 'Should save a new spec' {
            $Reference  = New-SpecFile -Name 'ref1.json'
            $Output     = Join-Path -Path $TestDrive -ChildPath 'out1'
            $Run        = Invoke-GetScript -Argument "-ReferencePath '$Reference' -OutputPath '$Output' -ApiVersion 2026-03-10"

            $Run.ExitCode | Should -Be 0 -Because $Run.Text
            $Run.Result.Status | Should -Be 'New'
            $Run.Result.Operations | Should -Be 2
            $Run.Result.OpenApi | Should -Be '3.0.3'
            (Join-Path -Path $Output -ChildPath 'api.github.com.2026-03-10.json') | Should -Exist
        }

        It 'Should report Unchanged when the file is identical' {
            $Reference  = New-SpecFile -Name 'ref2.json'
            $Output     = Join-Path -Path $TestDrive -ChildPath 'out2'
            $null       = Invoke-GetScript -Argument "-ReferencePath '$Reference' -OutputPath '$Output'"
            $Run        = Invoke-GetScript -Argument "-ReferencePath '$Reference' -OutputPath '$Output'"

            $Run.Result.Status | Should -Be 'Unchanged'
        }

        It 'Should report added operations, replace the file, & archive the old one' {
            $Output     = Join-Path -Path $TestDrive -ChildPath 'out3'
            $Archive    = Join-Path -Path $TestDrive -ChildPath 'archive3'
            $Old        = New-SpecFile -Name 'ref3a.json' -Operation 'get'
            $New        = New-SpecFile -Name 'ref3b.json' -Operation 'get', 'delete'
            $null       = Invoke-GetScript -Argument "-ReferencePath '$Old' -OutputPath '$Output' -ArchivePath '$Archive'"
            $Run        = Invoke-GetScript -Argument "-ReferencePath '$New' -OutputPath '$Output' -ArchivePath '$Archive'"

            $Run.Result.Status | Should -Be 'Replaced'
            @($Run.Result.Added) | Should -Contain 'DELETE /things/{id}'
            @($Run.Result.Removed).Count | Should -Be 0
            (Get-FileHash -Path $Run.Result.Path).Hash | Should -Be (Get-FileHash -Path $New).Hash
            @(Get-ChildItem -Path $Archive -Recurse -Filter '*.json').Count | Should -Be 1
        }

        It 'Should not write anything with -WhatIf' {
            $Reference  = New-SpecFile -Name 'ref4.json'
            $Output     = Join-Path -Path $TestDrive -ChildPath 'out4'
            $Run        = Invoke-GetScript -Argument "-ReferencePath '$Reference' -OutputPath '$Output' -WhatIf"

            $Run.ExitCode | Should -Be 0
            (Join-Path -Path $Output -ChildPath 'api.github.com.2026-03-10.json') | Should -Not -Exist
        }

        It 'Should fail on invalid JSON' {
            $Reference  = New-SpecFile -Name 'ref5.json' -Raw '{ not json'
            $Run        = Invoke-GetScript -Argument "-ReferencePath '$Reference' -OutputPath '$(Join-Path -Path $TestDrive -ChildPath 'out5')'"

            $Run.ExitCode | Should -Be 1
            $Run.Text | Should -Match 'not valid JSON'
        }

        It 'Should fail when the document is not OpenAPI 3' {
            $Reference  = New-SpecFile -Name 'ref6.json' -OpenApi '2.0'
            $Run        = Invoke-GetScript -Argument "-ReferencePath '$Reference' -OutputPath '$(Join-Path -Path $TestDrive -ChildPath 'out6')'"

            $Run.ExitCode | Should -Be 1
            $Run.Text | Should -Match 'OpenAPI 3'
        }

        It 'Should fail when the reference file does not exist' {
            $Run = Invoke-GetScript -Argument "-ReferencePath '$(Join-Path -Path $TestDrive -ChildPath 'missing.json')' -OutputPath '$TestDrive'"
            $Run.ExitCode | Should -Be 1
        }

        It 'Should pin the 2026-03-10 spec & the raw.githubusercontent.com url by default' {
            $Text = Get-Content -Path $GetScript -Raw
            $Text | Should -Match "ApiVersion = '2026-03-10'"
            $Text | Should -Match 'raw\.githubusercontent\.com/github/rest-api-description'
        }

    }

}
