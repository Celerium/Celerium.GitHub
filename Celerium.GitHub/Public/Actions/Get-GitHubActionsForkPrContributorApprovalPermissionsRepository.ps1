function Get-GitHubActionsForkPrContributorApprovalPermissionsRepository {
<#
    .SYNOPSIS
        Get fork PR contributor approval permissions for a repository

    .DESCRIPTION
        The Get-GitHubActionsForkPrContributorApprovalPermissionsRepository cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval endpoint (Get fork PR contributor approval permissions for a repository)

        Gets the fork PR contributor approval policy for a repository.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsForkPrContributorApprovalPermissionsRepository -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-fork-pr-contributor-approval-permissions-repository
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-fork-pr-contributor-approval-permissions-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsForkPrContributorApprovalPermissionsRepository.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsForkPrContributorApprovalPermissionsRepository')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval'
            OperationId = 'actions/get-fork-pr-contributor-approval-permissions-repository'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
