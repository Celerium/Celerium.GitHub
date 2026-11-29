<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: 03-CreateUpdateDelete.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Creates, updates, & deletes a temporary repository with -WhatIf & -Confirm support

.DESCRIPTION
    Shows the write commands. The HTTP method decides the verb:

        POST    New-GitHub<Noun>        New-GitHubRepositoryForAuthenticatedUser, New-GitHubIssue
        PATCH   Set-GitHub<Noun>        Set-GitHubRepository, Set-GitHubIssue
        PUT     Set-GitHub<Noun>
        DELETE  Remove-GitHub<Noun>     Remove-GitHubRepository

    Every write command supports -WhatIf (shows the request without sending it) & -Confirm.
    DELETE commands have a High confirm impact & ask for confirmation by default

    This script creates a PRIVATE repository in the authenticated account, adds an issue, updates the
    repository, & deletes it again. Run it with -WhatIf first. Deleting a repository needs the
    delete_repo permission & cannot be undone

.PARAMETER Name
    The name of the temporary repository

    Default value: celerium-example-<random>

.PARAMETER Token
    The token as a SecureString (optional when GITHUB_TOKEN is set)

.PARAMETER KeepRepository
    Does not delete the repository at the end

.EXAMPLE
    .\03-CreateUpdateDelete.ps1 -WhatIf

    Shows every request that would be sent, nothing is created

.EXAMPLE
    .\03-CreateUpdateDelete.ps1 -Confirm

    Asks before every change

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

#Requires -Version 5.1

[CmdletBinding(SupportsShouldProcess = $true)]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$Name = "celerium-example-$([guid]::NewGuid().ToString('N').Substring(0, 8))",

    [Parameter(Mandatory = $false)]
    [securestring]$Token,

    [Parameter(Mandatory = $false)]
    [switch]$KeepRepository
)

$RepositoryModule = Join-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -ChildPath 'Celerium.GitHub/Celerium.GitHub.psd1'
if (Get-Module -ListAvailable -Name Celerium.GitHub) { Import-Module -Name Celerium.GitHub -Force }
else { Import-Module -Name $RepositoryModule -Force }

if ($Token) { Add-GitHubApiKey -ApiKeySecureString $Token }

# -WhatIf is passed on to the module commands, they only show the request
$Common = @{ WhatIf = $WhatIfPreference; ErrorAction = 'Stop' }

$Me = Get-GitHubUserAuthenticated -ErrorAction Stop
$Owner = $Me.login

# POST /user/repos
$Repository = New-GitHubRepositoryForAuthenticatedUser -Name $Name -Description 'Created by a Celerium.GitHub example' -Private -AutoInit @Common
if ($WhatIfPreference) { return }

Write-Output "Created [ $($Repository.full_name) ]"

try {

    # PATCH /repos/{owner}/{repo}  (boolean parameters are switches, -HasWiki:$false sends false)
    $Repository = Set-GitHubRepository -Owner $Owner -Repo $Name -Description 'Updated by a Celerium.GitHub example' -HasWiki:$false @Common
    Write-Output "Updated the description: $($Repository.description)"

    # POST /repos/{owner}/{repo}/issues  (the issue text is -BodyText, because -Body is the whole request body)
    $Issue = New-GitHubIssue -Owner $Owner -Repo $Name -Title 'Example issue' -BodyText 'Created by the Celerium.GitHub examples' @Common
    Write-Output "Created issue #$($Issue.number)"

    # PATCH /repos/{owner}/{repo}/issues/{issue_number}
    $null = Set-GitHubIssue -Owner $Owner -Repo $Name -IssueNumber $Issue.number -State closed @Common
    Write-Output "Closed issue #$($Issue.number)"

}
finally {

    if (-not $KeepRepository) {
        # DELETE /repos/{owner}/{repo}  asks for confirmation (ConfirmImpact High) unless -Confirm:$false is used
        Remove-GitHubRepository -Owner $Owner -Repo $Name -ErrorAction Continue
        Write-Output "Deleted [ $Owner/$Name ]"
    }

}
