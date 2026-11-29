function Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization {
<#
    .SYNOPSIS
        Get artifact and log retention settings for an organization

    .DESCRIPTION
        The Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/artifact-and-log-retention endpoint (Get artifact and log retention settings for an organization)

        Gets retention settings for checks, workflow runs, commit statuses, artifacts, and logs for an organization.

        Checks include check suites, check runs, and check annotations. These settings also apply to checks and commit statuses created by third-party integrations, and are not limited to data created by GitHub Actions.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope or the "Actions policies" fine-grained permission to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/permissions/artifact-and-log-retention
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization -Org 'github'

        Invokes GET /orgs/{org}/actions/permissions/artifact-and-log-retention

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-artifact-and-log-retention-settings-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-artifact-and-log-retention-settings-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsArtifactAndLogRetentionSettingsOrganization')]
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
            Path        = '/orgs/{org}/actions/permissions/artifact-and-log-retention'
            OperationId = 'actions/get-artifact-and-log-retention-settings-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
