function Get-GitHubRepositoryCollaborators {
<#
    .SYNOPSIS
        List repository collaborators

    .DESCRIPTION
        The Get-GitHubRepositoryCollaborators cmdlet invokes the GET method of the /repos/{owner}/{repo}/collaborators endpoint (List repository collaborators)

        For organization-owned repositories, the list of collaborators includes outside collaborators, organization members that are direct collaborators, organization members with access through team memberships, organization members with access through default organization permissions, and organization owners.
        The 'permissions' hash returned in the response contains the base role permissions of the collaborator. The 'role_name' is the highest role assigned to the collaborator after considering all sources of grants, including: repo, teams, organization, and enterprise.
        There is presently not a way to differentiate between an organization level grant and a repository level grant from this endpoint response.

        Team members will include the members of child teams.

        The authenticated user must have write, maintain, or admin privileges on the repository to use this endpoint. For organization-owned repositories, the authenticated user needs to be a member of the organization.
        OAuth app tokens and personal access tokens (classic) need the 'read:org' and 'repo' scopes to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/collaborators
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Affiliation
        Filter collaborators returned by their affiliation. 'outside' means all outside collaborators of an organization-owned repository. 'direct' means all collaborators with permissions to an organization-owned repository, regardless of organization membership status. 'all' means all collaborators the authenticated user can see.

        Query parameter [ affiliation ]

        Default value: all

        Allowed values:
        'outside', 'direct', 'all'

    .PARAMETER Permission
        Filter collaborators by the permissions they have on the repository. If not specified, all collaborators will be returned.

        Query parameter [ permission ]

        Allowed values:
        'pull', 'triage', 'moderate', 'push', 'maintain', 'admin'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryCollaborators -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/collaborators

    .EXAMPLE
        Get-GitHubRepositoryCollaborators -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-collaborators
        Category: collaborators / collaborators

    .LINK
        https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#list-repository-collaborators
        https://celerium.github.io/Celerium.GitHub/site/Collaborators/Get-GitHubRepositoryCollaborators.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCollaborators')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [ValidateSet('outside', 'direct', 'all')]
        [string]$Affiliation,

        [ValidateSet('pull', 'triage', 'moderate', 'push', 'maintain', 'admin')]
        [string]$Permission,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Affiliation = 'affiliation'; Permission = 'permission'; PerPage = 'per_page'; Page = 'page' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/collaborators'
            OperationId = 'repos/list-collaborators'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
