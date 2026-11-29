<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: 05-Pagination.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pages through list endpoints & watches the rate limit

.DESCRIPTION
    List endpoints return one page (30 items by default). Commands for list endpoints have:

        -PerPage      items per page (1 to 100)
        -Page         the page number
        -AllResults   follows the Link header until there are no more pages & streams the items

    With -AllResults & no -PerPage the module asks for 100 items per page. Items are written to the
    pipeline as they arrive, so Select-Object -First stops early

    Get-GitHubLastResponse returns the metadata of the last response, including the rate limit
    (Limit, Remaining, Used, Reset in UTC, Resource). Get-GitHubRateLimit returns every rate limit
    of the token & does not count against the limit.

    When the rate limit is used up the module waits for the reset (up to 300 seconds by default,
    see Initialize-GitHubModuleSettings -MaxRateLimitWaitSeconds) & writes a warning

.PARAMETER Owner
    The owner of the repository

.PARAMETER Repo
    The name of the repository

.PARAMETER Token
    The token as a SecureString (optional when GITHUB_TOKEN is set)

.EXAMPLE
    .\05-Pagination.ps1 -Owner octocat -Repo Hello-World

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

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Repo,

    [Parameter(Mandatory = $false)]
    [securestring]$Token
)

$RepositoryModule = Join-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -ChildPath 'Celerium.GitHub/Celerium.GitHub.psd1'
if (Get-Module -ListAvailable -Name Celerium.GitHub) { Import-Module -Name Celerium.GitHub -Force }
else { Import-Module -Name $RepositoryModule -Force }

if ($Token) { Add-GitHubApiKey -ApiKeySecureString $Token }

# One page of 10 items
$FirstPage = @(Get-GitHubRepositoryContributors -Owner $Owner -Repo $Repo -PerPage 10 -Page 1 -ErrorAction Stop)
Write-Output "Page 1 has [ $($FirstPage.Count) ] contributors"

# The rate limit of the request that was just made
$Last = Get-GitHubLastResponse
Write-Output "Last request: $($Last.Method) $($Last.Uri) -> $($Last.StatusCode)"
Write-Output "Rate limit: $($Last.RateLimit.Remaining) of $($Last.RateLimit.Limit) left, resets at $($Last.RateLimit.Reset) UTC"

# Every page
$All = @(Get-GitHubRepositoryContributors -Owner $Owner -Repo $Repo -AllResults -ErrorAction Stop)
Write-Output "All pages: [ $($All.Count) ] contributors"

# Stop early: only the first 5 items are needed (-AllResults streams page by page)
Get-GitHubIssueForRepo -Owner $Owner -Repo $Repo -State all -AllResults -ErrorAction Stop | Select-Object -First 5 -Property number, title, state

# All rate limits of the token (does not count against the limit)
$Limits = Get-GitHubRateLimit
Write-Output "Core: $($Limits.resources.core.remaining) of $($Limits.resources.core.limit), search: $($Limits.resources.search.remaining) of $($Limits.resources.search.limit)"
