<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: 06-ErrorHandling.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Handles GitHub API errors

.DESCRIPTION
    A failed request writes a normal PowerShell error record. Use -ErrorAction Stop to turn it
    into a terminating error that try/catch can handle. The error record has:

        $_.FullyQualifiedErrorId    GitHubApi.<status code>, such as GitHubApi.404
        $_.CategoryInfo.Category    ObjectNotFound (404), AuthenticationError (401), PermissionDenied (403),
                                    ResourceExists (409), InvalidData (422), LimitsExceeded (429), ConnectionError (5xx)
        $_.Exception.Message        GitHub API [404 Not Found] GET /repos/x/y: Not Found (https://docs.github.com/...)
        $_.TargetObject             StatusCode, Method, Uri, Message, DocumentationUrl, Errors, RequestId

    Include the RequestId when you ask GitHub support for help. A rate limit is waited for
    automatically (up to MaxRateLimitWaitSeconds), a longer wait is returned as a LimitsExceeded error

    Endpoints that answer 204 for yes & 404 for no (for example 'is this repository starred')
    return $true or $false instead of an error

.PARAMETER Owner
    The owner of the repository

.PARAMETER Repo
    The name of a repository that does not exist (used to show a 404)

    Default value: this-repository-does-not-exist-0001

.PARAMETER Token
    The token as a SecureString (optional when GITHUB_TOKEN is set)

.EXAMPLE
    .\06-ErrorHandling.ps1 -Owner octocat

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

#Requires -Version 5.1

[CmdletBinding()]
param (
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Owner,

    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$Repo = 'this-repository-does-not-exist-0001',

    [Parameter(Mandatory = $false)]
    [securestring]$Token
)

$RepositoryModule = Join-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -ChildPath 'Celerium.GitHub/Celerium.GitHub.psd1'
if (Get-Module -ListAvailable -Name Celerium.GitHub) { Import-Module -Name Celerium.GitHub -Force }
else { Import-Module -Name $RepositoryModule -Force }

if ($Token) { Add-GitHubApiKey -ApiKeySecureString $Token }

try {
    $null = Get-GitHubRepository -Owner $Owner -Repo $Repo -ErrorAction Stop
}
catch {

    $Details = $_.TargetObject

    switch ($_.FullyQualifiedErrorId) {
        'GitHubApi.404' { Write-Warning "[ $Owner/$Repo ] was not found (or the token cannot see it)" }
        'GitHubApi.401' { Write-Warning 'The token is missing or invalid, see 01-Authentication.ps1' }
        'GitHubApi.403' { Write-Warning "Forbidden: $($Details.Message)" }
        'GitHubApi.422' { Write-Warning "Validation failed: $($Details.Errors | ConvertTo-Json -Compress -Depth 5)" }
        default         { Write-Warning "Unexpected error: $($_.Exception.Message)" }
    }

    Write-Output "Status code    : $($Details.StatusCode)"
    Write-Output "Request        : $($Details.Method) $($Details.Uri)"
    Write-Output "Message        : $($Details.Message)"
    Write-Output "Documentation  : $($Details.DocumentationUrl)"
    Write-Output "Request id     : $($Details.RequestId)"
    Write-Output "Category       : $($_.CategoryInfo.Category)"

}

# -ErrorAction SilentlyContinue returns nothing for a failed request, check for the error afterwards
$Missing = Get-GitHubRepository -Owner $Owner -Repo $Repo -ErrorAction SilentlyContinue -ErrorVariable RequestError
if (-not $Missing -and $RequestError) { Write-Output "Silently failed with [ $($RequestError[0].FullyQualifiedErrorId) ]" }

# Yes / no endpoints return $true or $false (204 = $true, 404 = $false)
$IsStarred = Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser -Owner $Owner -Repo $Repo -ErrorAction SilentlyContinue
Write-Output "Starred: $IsStarred"

# Test-GitHubApiKey never throws
$Check = Test-GitHubApiKey
Write-Output "Token valid: $($Check.Success) ($($Check.Message))"
