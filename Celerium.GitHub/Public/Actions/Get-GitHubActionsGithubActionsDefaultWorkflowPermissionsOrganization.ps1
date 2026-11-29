function Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization {
<#
    .SYNOPSIS
        Get default workflow permissions for an organization

    .DESCRIPTION
        The Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/workflow endpoint (Get default workflow permissions for an organization)

        Gets the default workflow permissions granted to the 'GITHUB_TOKEN' when running workflows in an organization,
        as well as whether GitHub Actions can submit approving pull request reviews. For more information, see
        "Setting the permissions of the GITHUB_TOKEN for your organization (https://docs.github.com/organizations/managing-organization-settings/disabling-or-limiting-github-actions-for-your-organization#setting-the-permissions-of-the-github_token-for-your-organization)."

        OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/permissions/workflow
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization -Org 'github'

        Invokes GET /orgs/{org}/actions/permissions/workflow

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-github-actions-default-workflow-permissions-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-default-workflow-permissions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsGithubActionsDefaultWorkflowPermissionsOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/actions/permissions/workflow'
            OperationId = 'actions/get-github-actions-default-workflow-permissions-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
