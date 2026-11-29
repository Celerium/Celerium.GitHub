function Get-GitHubActionsGithubActionsPermissionsOrganization {
<#
    .SYNOPSIS
        Get GitHub Actions permissions for an organization

    .DESCRIPTION
        The Get-GitHubActionsGithubActionsPermissionsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions endpoint (Get GitHub Actions permissions for an organization)

        Gets the GitHub Actions permissions policy for repositories and allowed actions and reusable workflows in an organization.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/permissions
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsGithubActionsPermissionsOrganization -Org 'github'

        Invokes GET /orgs/{org}/actions/permissions

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-github-actions-permissions-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-github-actions-permissions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsGithubActionsPermissionsOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsGithubActionsPermissionsOrganization')]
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
            Path        = '/orgs/{org}/actions/permissions'
            OperationId = 'actions/get-github-actions-permissions-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
