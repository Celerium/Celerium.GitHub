function Get-GitHubActionsAllowedActionsOrganization {
<#
    .SYNOPSIS
        Get allowed actions and reusable workflows for an organization

    .DESCRIPTION
        The Get-GitHubActionsAllowedActionsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/selected-actions endpoint (Get allowed actions and reusable workflows for an organization)

        Gets the selected actions and reusable workflows that are allowed in an organization. To use this endpoint, the organization permission policy for 'allowed_actions' must be configured to 'selected'. For more information, see "Set GitHub Actions permissions for an organization (#set-github-actions-permissions-for-an-organization)."

        OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/permissions/selected-actions
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsAllowedActionsOrganization -Org 'github'

        Invokes GET /orgs/{org}/actions/permissions/selected-actions

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-allowed-actions-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsAllowedActionsOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsAllowedActionsOrganization')]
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
            Path        = '/orgs/{org}/actions/permissions/selected-actions'
            OperationId = 'actions/get-allowed-actions-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
