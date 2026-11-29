#
# PSScriptAnalyzer settings for Celerium.GitHub
#
# Used by the PSScriptAnalyzer Pester tests, the CI analyze job, & the PSScriptAnalyzer SARIF workflow
#
#   Invoke-ScriptAnalyzer -Path .\Celerium.GitHub -Recurse -Settings .\build\PSScriptAnalyzerSettings.psd1
#

@{

    Severity = @('Error', 'Warning')

    ExcludeRules = @(

        # The command names (nouns) are derived from the GitHub OpenAPI operation ids, which are often plural by
        # design (Get-GitHubActionsCache, Get-GitHubStatistics, Get-GitHubSettings...). They must not be changed
        'PSUseSingularNouns'

        # The module stores the personal access token as a SecureString & accepts a plain string -ApiKey for pipeline
        # convenience (Add-GitHubApiKey). The string is converted to a SecureString immediately & never logged
        'PSAvoidUsingConvertToSecureStringWithPlainText'

    )

    Rules = @{

        PSUseCompatibleSyntax = @{
            Enable          = $true
            TargetVersions  = @('5.1', '7.0')
        }

    }

}
