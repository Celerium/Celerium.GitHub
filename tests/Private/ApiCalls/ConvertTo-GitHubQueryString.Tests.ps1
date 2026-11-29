<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: ConvertTo-GitHubQueryString.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the ConvertTo-GitHubQueryString & Resolve-GitHubRequestPath private functions

.PARAMETER ModuleName
    The name of the local module to import

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.LINK
    https://celerium.org
#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.GitHub',

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory = $true)]
    [ValidateSet('built', 'notBuilt')]
    [string]$BuildTarget
)

BeforeAll {
    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name

    $QueryCases = @(
        @{ Name = 'simple values';          Query = @{ per_page = 100; state = 'open' };            Expected = 'per_page=100&state=open' }
        @{ Name = 'sorted keys';            Query = @{ z = 1; a = 2; m = 3 };                       Expected = 'a=2&m=3&z=1' }
        @{ Name = 'null values skipped';    Query = @{ a = $null; b = 1 };                          Expected = 'b=1' }
        @{ Name = 'booleans';               Query = @{ a = $true; b = $false };                     Expected = 'a=true&b=false' }
        @{ Name = 'repeated array keys';    Query = @{ labels = @('a', 'b') };                      Expected = 'labels=a&labels=b' }
        @{ Name = 'single item array';      Query = @{ labels = @('a') };                           Expected = 'labels=a' }
        @{ Name = 'empty array skipped';    Query = @{ labels = @(); a = 1 };                       Expected = 'a=1' }
        @{ Name = 'escaped values';         Query = @{ q = 'a b&c=d/e+f' };                         Expected = 'q=a%20b%26c%3Dd%2Fe%2Bf' }
        @{ Name = 'escaped unicode';        Query = @{ q = [string][char]0x00E9 };                  Expected = 'q=%C3%A9' }
        @{ Name = 'escaped keys';           Query = @{ 'a b' = 1 };                                 Expected = 'a%20b=1' }
        @{ Name = 'empty hashtable';        Query = @{};                                            Expected = '' }
        @{ Name = 'numbers use invariant';  Query = @{ a = 1.5 };                                   Expected = 'a=1.5' }
    )

    $DatesCases = @(
        @{ Name = 'utc datetime';           Kind = 'Utc' }
        @{ Name = 'local datetime';         Kind = 'Local' }
    )

    $PathCases = @(
        @{ Name = 'one placeholder';        Path = '/users/{username}';                         Parameters = @{ username = 'octocat' };                     Expected = '/users/octocat' }
        @{ Name = 'two placeholders';       Path = '/repos/{owner}/{repo}';                     Parameters = @{ owner = 'octo cat'; repo = 'Hello-World' }; Expected = '/repos/octo%20cat/Hello-World' }
        @{ Name = 'slashes in {path}';      Path = '/repos/{owner}/{repo}/contents/{path}';     Parameters = @{ owner = 'o'; repo = 'r'; path = 'docs/my file.md' }; Expected = '/repos/o/r/contents/docs/my%20file.md' }
        @{ Name = 'slashes in {ref}';       Path = '/repos/{owner}/{repo}/git/ref/{ref}';       Parameters = @{ owner = 'o'; repo = 'r'; ref = 'heads/feature/a#1' }; Expected = '/repos/o/r/git/ref/heads/feature/a%231' }
        @{ Name = 'reserved characters';    Path = '/x/{a}';                                    Parameters = @{ a = 'a?b%c' };                              Expected = '/x/a%3Fb%25c' }
        @{ Name = 'no placeholders';        Path = '/zen';                                      Parameters = @{};                                           Expected = '/zen' }
        @{ Name = 'extra parameters';       Path = '/zen';                                      Parameters = @{ unused = 'x' };                             Expected = '/zen' }
        @{ Name = 'numeric value';          Path = '/repos/{owner}/{repo}/issues/{issue_number}'; Parameters = @{ owner = 'o'; repo = 'r'; issue_number = 42 }; Expected = '/repos/o/r/issues/42' }
    )
}

Describe "Testing the query string & path functions with [ $PesterTestName ]" -Tag @('ApiCalls') {

    Context "[ ConvertTo-GitHubQueryString ] testing function" {

        It "Builds the query string for <Name>" -ForEach $QueryCases {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Query = $Query } -ScriptBlock { ConvertTo-GitHubQueryString -Query $Query }
            $Result | Should -BeExactly $Expected
        }

        It "Formats a [ <Name> ] as UTC without milliseconds" -ForEach $DatesCases {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Kind = $Kind } -ScriptBlock {
                $Date = New-Object -TypeName System.DateTime -ArgumentList 2025, 1, 2, 3, 4, 5, 678, ([System.DateTimeKind]::$Kind)
                $Expected = $Date.ToUniversalTime().ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", [System.Globalization.CultureInfo]::InvariantCulture)
                @{ Query = ConvertTo-GitHubQueryString -Query @{ since = $Date }; Expected = "since=$([System.Uri]::EscapeDataString($Expected))" }
            }
            $Result.Query | Should -BeExactly $Result.Expected
            $Result.Query | Should -Match '^since=\d{4}-\d{2}-\d{2}T\d{2}%3A\d{2}%3A\d{2}Z$'
        }

        It "Sends an array as comma separated values when listed" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                ConvertTo-GitHubQueryString -Query @{ labels = 'a', 'b'; state = 'open' } -CommaSeparatedParameter 'labels'
            }
            $Result | Should -BeExactly 'labels=a,b&state=open'
        }

        It "Escapes every item of a comma separated array" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                ConvertTo-GitHubQueryString -Query @{ l = 'a b', 'c,d' } -CommaSeparatedParameter 'l'
            }
            $Result | Should -BeExactly 'l=a%20b,c%2Cd'
        }

        It "Only combines the listed keys" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                ConvertTo-GitHubQueryString -Query @{ a = 1, 2; b = 3, 4 } -CommaSeparatedParameter 'a'
            }
            $Result | Should -BeExactly 'a=1,2&b=3&b=4'
        }

        It "Returns an empty string for a null query" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock { ConvertTo-GitHubQueryString -Query $null }
            $Result | Should -BeExactly ''
        }

    }

    Context "[ Resolve-GitHubRequestPath ] testing function" {

        It "Resolves <Name>" -ForEach $PathCases {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Path = $Path; Parameters = $Parameters } -ScriptBlock {
                Resolve-GitHubRequestPath -Path $Path -PathParameters $Parameters
            }
            $Result | Should -BeExactly $Expected
        }

        It "Throws when a placeholder has no value" {
            { InModuleScope -ModuleName $ModuleName -ScriptBlock { Resolve-GitHubRequestPath -Path '/repos/{owner}/{repo}' -PathParameters @{ owner = 'o' } } } |
                Should -Throw '*repo*'
        }

        It "Throws when a placeholder value is null or empty" -ForEach @(@{ Value = $null }, @{ Value = '' }) {
            { InModuleScope -ModuleName $ModuleName -Parameters @{ Value = $Value } -ScriptBlock { Resolve-GitHubRequestPath -Path '/repos/{owner}' -PathParameters @{ owner = $Value } } } |
                Should -Throw '*owner*'
        }

    }

}
