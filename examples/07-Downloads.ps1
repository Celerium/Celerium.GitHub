<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: 07-Downloads.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Downloads files with -OutFile & calls any endpoint with Invoke-GitHubRequest

.DESCRIPTION
    Endpoints that return a file (repository archives, workflow logs, artifacts) have an -OutFile
    parameter. The response bytes are written to the file & the FileInfo object is returned.
    GitHub redirects downloads to a pre-signed url on another host, the module follows the redirect
    & does not send the Authorization header to that host.

    Invoke-GitHubRequest is the escape hatch for endpoints that are not covered, or when you
    want the raw response: -Method, -Path (a template such as /repos/{owner}/{repo}), -PathParameters,
    -Query, -Body, -AllResults, -Raw (StatusCode, Headers, Content, Uri)

    Files are written to a new folder in the temp folder, nothing is overwritten

.PARAMETER Owner
    The owner of the repository

.PARAMETER Repo
    The name of the repository

.PARAMETER Ref
    The branch, tag, or commit to download

    Default value: the default branch

.PARAMETER Token
    The token as a SecureString (optional when GITHUB_TOKEN is set, public repositories work without a token)

.EXAMPLE
    .\07-Downloads.ps1 -Owner octocat -Repo Hello-World

.INPUTS
    N/A

.OUTPUTS
    System.IO.FileInfo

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
    [string]$Ref,

    [Parameter(Mandatory = $false)]
    [securestring]$Token
)

$RepositoryModule = Join-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -ChildPath 'Celerium.GitHub/Celerium.GitHub.psd1'
if (Get-Module -ListAvailable -Name Celerium.GitHub) { Import-Module -Name Celerium.GitHub -Force }
else { Import-Module -Name $RepositoryModule -Force }

if ($Token) { Add-GitHubApiKey -ApiKeySecureString $Token }

$OutputFolder = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "celerium-github-$([guid]::NewGuid().ToString('N').Substring(0, 8))"
New-Item -Path $OutputFolder -ItemType Directory | Out-Null

# GET /repos/{owner}/{repo}/zipball/{ref}
# -Ref is required by the endpoint, the default branch is looked up when it is not given
if (-not $Ref) { $Ref = (Get-GitHubRepository -Owner $Owner -Repo $Repo -ErrorAction Stop).default_branch }
$ArchiveParameters = @{ Owner = $Owner; Repo = $Repo; Ref = $Ref; OutFile = (Join-Path -Path $OutputFolder -ChildPath "$Repo.zip") }

$Archive = Get-GitHubRepositoryDownloadZipballArchive @ArchiveParameters -ErrorAction Stop
Write-Output "Downloaded [ $($Archive.FullName) ] ($([math]::Round($Archive.Length / 1KB)) KB)"

# The same request with Invoke-GitHubRequest, the path is a template & the values are escaped
$Raw = Invoke-GitHubRequest -Path '/repos/{owner}/{repo}/languages' -PathParameters @{ owner = $Owner; repo = $Repo } -Raw -ErrorAction Stop
Write-Output "Invoke-GitHubRequest returned [ $($Raw.StatusCode) ] from [ $($Raw.Uri) ]"

# Query parameters use the names of the documentation (snake_case)
Invoke-GitHubRequest -Path '/repos/{owner}/{repo}/commits' -PathParameters @{ owner = $Owner; repo = $Repo } -Query @{ per_page = 3 } -ErrorAction Stop |
    Select-Object -Property sha, @{ Name = 'message'; Expression = { ($_.commit.message -split "`n")[0] } }

# Your own OutFile with Invoke-GitHubRequest
$null = Invoke-GitHubRequest -Path '/octocat' -OutFile (Join-Path -Path $OutputFolder -ChildPath 'octocat.txt') -ErrorAction Stop

Get-ChildItem -Path $OutputFolder
