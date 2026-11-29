<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: 01-Authentication.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Imports Celerium.GitHub & configures authentication

.DESCRIPTION
    Shows the ways to give the module a GitHub token. The token is never hardcoded:

        1. The GITHUB_TOKEN (or GH_TOKEN) environment variable is used automatically, nothing else is needed
        2. A SecureString is stored in memory with Add-GitHubApiKey for the PowerShell session
        3. The token is typed in when it is asked for (Read-Host -AsSecureString)

    The script finishes by validating the token with Test-GitHubApiKey. Test-GitHubApiKey never
    throws, it returns Success = $false & a message when the token is not valid

    Use a fine-grained personal access token with the least permissions that you need

.PARAMETER Token
    The token as a SecureString. When it is not used, the GITHUB_TOKEN / GH_TOKEN environment
    variable is used, or the token is asked for

.PARAMETER BaseUri
    The API url of a GitHub Enterprise Server, such as https://github.example.com/api/v3
    (the default is https://api.github.com)

.PARAMETER SaveSettings
    Saves the settings to the settings file (the token is encrypted with DPAPI on Windows only)

.EXAMPLE
    .\01-Authentication.ps1

    Uses GITHUB_TOKEN when it is set, otherwise asks for the token

.EXAMPLE
    $Token = Read-Host -Prompt 'GitHub token' -AsSecureString
    .\01-Authentication.ps1 -Token $Token

    Uses the token that was typed in

.EXAMPLE
    .\01-Authentication.ps1 -BaseUri 'https://github.example.com/api/v3'

    Authenticates against a GitHub Enterprise Server

.INPUTS
    N/A

.OUTPUTS
    PSCustomObject

.LINK
    https://celerium.org

#>

#Requires -Version 5.1

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [securestring]$Token,

    [Parameter(Mandatory = $false)]
    [string]$BaseUri,

    [Parameter(Mandatory = $false)]
    [switch]$SaveSettings
)

# Import the installed module (Install-Module Celerium.GitHub) or the module in this repository
$RepositoryModule = Join-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -ChildPath 'Celerium.GitHub/Celerium.GitHub.psd1'
if (Get-Module -ListAvailable -Name Celerium.GitHub) { Import-Module -Name Celerium.GitHub -Force }
else { Import-Module -Name $RepositoryModule -Force }

# GitHub Enterprise Server (or Enterprise Cloud with data residency)
if ($BaseUri) { Add-GitHubBaseUri -BaseUri $BaseUri }

if ($Token) {
    # The token is kept as a SecureString in the module
    Add-GitHubApiKey -ApiKeySecureString $Token
}
elseif (-not $env:GITHUB_TOKEN -and -not $env:GH_TOKEN) {
    Add-GitHubApiKey -ApiKeySecureString (Read-Host -Prompt 'GitHub token' -AsSecureString)
}

$Result = Test-GitHubApiKey

if ($Result.Success) {
    Write-Output "Authenticated as [ $($Result.Login) ] with the token from [ $($Result.TokenSource) ]"
    Write-Output "Rate limit: $($Result.RateLimit.Remaining) of $($Result.RateLimit.Limit) requests left"
    if ($Result.Scopes) { Write-Output "Scopes (classic tokens): $($Result.Scopes -join ', ')" }
}
else {
    Write-Warning "The token was rejected: $($Result.Message)"
}

if ($SaveSettings -and $Result.Success) {
    Export-GitHubModuleSettings
    Write-Output "Settings saved, restore them in a later session with Import-GitHubModuleSettings"
}

$Result
