function Set-GitHubActionsAddSelectedRepoToOrgVariable {
<#
    .SYNOPSIS
        Add selected repository to an organization variable

    .DESCRIPTION
        The Set-GitHubActionsAddSelectedRepoToOrgVariable cmdlet invokes the PUT method of the /orgs/{org}/actions/variables/{name}/repositories/{repository_id} endpoint (Add selected repository to an organization variable)

        Adds a repository to an organization variable that is available to selected repositories.
        Organization variables that are available to selected repositories have their 'visibility' field set to 'selected'.

        Authenticated users must have collaborator access to a repository to create, update, or read secrets.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint. If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/actions/variables/{name}/repositories/{repository_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the variable.

        Path parameter [ name ]

    .PARAMETER RepositoryId
        The repository_id value of the request

        Path parameter [ repository_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsAddSelectedRepoToOrgVariable -Org 'github' -Name '<name>' -RepositoryId 1

        Invokes PUT /orgs/{org}/actions/variables/{name}/repositories/{repository_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/add-selected-repo-to-org-variable
        Category: actions / variables

    .LINK
        https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#add-selected-repository-to-an-organization-variable
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsAddSelectedRepoToOrgVariable.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsAddSelectedRepoToOrgVariable')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RepositoryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Name = 'name'; RepositoryId = 'repository_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/orgs/{org}/actions/variables/{name}/repositories/{repository_id}'
            OperationId = 'actions/add-selected-repo-to-org-variable'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Add selected repository to an organization variable')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
