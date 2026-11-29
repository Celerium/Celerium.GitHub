<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: 02-GetResources.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Gets resources from GitHub (read only)

.DESCRIPTION
    Shows read only commands. GET endpoints are named Get-GitHub<Noun>. Path parameters of the
    endpoint (owner, repo) become mandatory parameters (-Owner, -Repo) & the query parameters
    become optional parameters

        GET /user                       Get-GitHubUserAuthenticated
        GET /repos/{owner}/{repo}       Get-GitHubRepository
        GET /repos/{owner}/{repo}/languages   Get-GitHubRepositoryLanguages

    Every command also has an alias, Get-GHRepository for Get-GitHubRepository

    The script only reads data. The token comes from the GITHUB_TOKEN environment variable or a
    SecureString parameter, see 01-Authentication.ps1

.PARAMETER Owner
    The owner (user or organization) of the repository

.PARAMETER Repo
    The name of the repository

.PARAMETER Token
    The token as a SecureString (optional when GITHUB_TOKEN is set, public data works without a token)

.EXAMPLE
    .\02-GetResources.ps1 -Owner octocat -Repo Hello-World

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

# A single object
$Repository = Get-GitHubRepository -Owner $Owner -Repo $Repo -ErrorAction Stop
Write-Output "$($Repository.full_name): $($Repository.description)"
Write-Output "Stars: $($Repository.stargazers_count), default branch: $($Repository.default_branch), visibility: $($Repository.visibility)"

# A hashtable-like object, the properties are the JSON properties of the response (snake_case)
$Languages = Get-GitHubRepositoryLanguages -Owner $Owner -Repo $Repo -ErrorAction Stop
$Languages.PSObject.Properties | ForEach-Object { Write-Output ("  {0,-12} {1,10} bytes" -f $_.Name, $_.Value) }

# The README (decoded content is base64 in the content property)
$Readme = Get-GitHubRepositoryReadme -Owner $Owner -Repo $Repo -ErrorAction Stop
Write-Output "README: $($Readme.name) ($($Readme.size) bytes)"

# The content of a file or folder at a ref (a branch, tag, or commit)
Get-GitHubRepositoryContent -Owner $Owner -Repo $Repo -Path 'README.md' -ErrorAction Stop | Select-Object -Property name, type, size

# The authenticated user (needs a token)
if ((Test-GitHubApiKey).Success) {
    $Me = Get-GitHubUserAuthenticated
    Write-Output "Signed in as [ $($Me.login) ]"
}

$Repository
