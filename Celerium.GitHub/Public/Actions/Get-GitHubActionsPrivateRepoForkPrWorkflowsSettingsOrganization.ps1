function Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization {
<#
    .SYNOPSIS
        Get private repo fork PR workflow settings for an organization

    .DESCRIPTION
        The Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos endpoint (Get private repo fork PR workflow settings for an organization)

        Gets the settings for whether workflows from fork pull requests can run on private repositories in an organization.

        Endpoint: GET /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization -Org 'github'

        Invokes GET /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-private-repo-fork-pr-workflows-settings-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-private-repo-fork-pr-workflow-settings-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsPrivateRepoForkPrWorkflowsSettingsOrganization')]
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
            Path        = '/orgs/{org}/actions/permissions/fork-pr-workflows-private-repos'
            OperationId = 'actions/get-private-repo-fork-pr-workflows-settings-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
