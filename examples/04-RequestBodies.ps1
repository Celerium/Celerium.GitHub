<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: 04-RequestBodies.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Shows typed parameters versus -Body for request bodies

.DESCRIPTION
    Every property of a JSON request body is a typed parameter of the command, with the name in
    PascalCase (has_issues -> -HasIssues, allow_squash_merge -> -AllowSquashMerge, a JSON
    boolean is a [switch], a JSON array is a typed array such as [string[]]).

    Every command that sends a body also has -Body, the complete raw body, with the JSON property
    names of the GitHub documentation (snake_case). Use -Body for properties that have no typed
    parameter yet, for a body that you already have as JSON, or for nested objects. Parameters that
    you bind override the same property in -Body. Only the bound parameters are sent, the module never
    invents defaults

    A body property that has the same name as a path or query parameter, or as a reserved
    parameter, gets a Body prefix (the issue 'body' text is -BodyText because -Body is the whole body)

    The script uses -WhatIf, it shows the requests & never changes anything. The verbose stream shows the
    request that would be sent

.PARAMETER Owner
    The owner of the repository

.PARAMETER Repo
    The name of the repository

.EXAMPLE
    .\04-RequestBodies.ps1 -Owner octocat -Repo Hello-World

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
    [string]$Repo
)

$RepositoryModule = Join-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -ChildPath 'Celerium.GitHub/Celerium.GitHub.psd1'
if (Get-Module -ListAvailable -Name Celerium.GitHub) { Import-Module -Name Celerium.GitHub -Force }
else { Import-Module -Name $RepositoryModule -Force }

# 1. Typed parameters, discoverable with tab completion & Get-Help
Set-GitHubRepository -Owner $Owner -Repo $Repo -Description 'New description' -HasIssues -HasWiki:$false -WhatIf -Verbose

# 2. The raw body with the JSON property names of the documentation
$Body = @{
    description = 'New description'
    has_issues  = $true
    has_wiki    = $false
}
Set-GitHubRepository -Owner $Owner -Repo $Repo -Body $Body -WhatIf -Verbose

# 3. Both together, the typed parameter wins over the same key in -Body
Set-GitHubRepository -Owner $Owner -Repo $Repo -Body $Body -Description 'The typed parameter wins' -WhatIf -Verbose

# 4. Arrays & the issue text (-BodyText)
New-GitHubIssue -Owner $Owner -Repo $Repo -Title 'Example' -BodyText 'Text of the issue' -Labels 'bug', 'help wanted' -Assignees $Owner -WhatIf -Verbose

# 5. A JSON string is sent as it is
Set-GitHubRepository -Owner $Owner -Repo $Repo -Body '{"description":"From a JSON string"}' -WhatIf -Verbose

# Find the parameters of any command
(Get-Command -Name Set-GitHubRepository).Parameters.Keys | Where-Object { $_ -notin [System.Management.Automation.Cmdlet]::CommonParameters }
