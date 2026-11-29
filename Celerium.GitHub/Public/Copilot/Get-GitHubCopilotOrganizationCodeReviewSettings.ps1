function Get-GitHubCopilotOrganizationCodeReviewSettings {
<#
    .SYNOPSIS
        Get Copilot code review settings for an organization

    .DESCRIPTION
        The Get-GitHubCopilotOrganizationCodeReviewSettings cmdlet invokes the GET method of the /orgs/{org}/copilot/code-review/settings endpoint (Get Copilot code review settings for an organization)

        Gets the Copilot code review settings for an organization. Currently this is the default review effort
        that repositories in the organization use when they do not choose their own.
        For each setting, the response includes the configured value, the effective value, the default inherited
        when nothing is configured, whether organization administrators can edit it, and whether the enterprise
        or the organization manages it.

        Organization owners can use this endpoint.
        OAuth app tokens and personal access tokens (classic) need either the
        'manage_billing:copilot' or 'read:org' scope.
        GitHub App tokens and fine-grained personal access tokens are not supported.

        Endpoint: GET /orgs/{org}/copilot/code-review/settings
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotOrganizationCodeReviewSettings -Org 'github'

        Invokes GET /orgs/{org}/copilot/code-review/settings

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-organization-code-review-settings
        Category: copilot / copilot-code-review
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-copilot-code-review-settings-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationCodeReviewSettings.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotOrganizationCodeReviewSettings')]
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
            Path        = '/orgs/{org}/copilot/code-review/settings'
            OperationId = 'copilot/get-organization-code-review-settings'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
