function Get-GitHubCopilotOrganizationCodeReviewRunner {
<#
    .SYNOPSIS
        Get the Copilot code review runner configuration for an organization

    .DESCRIPTION
        The Get-GitHubCopilotOrganizationCodeReviewRunner cmdlet invokes the GET method of the /orgs/{org}/copilot/code-review/runner endpoint (Get the Copilot code review runner configuration for an organization)

        Gets the runner configuration that Copilot code review uses for an organization.
        Until the organization saves a Copilot code review runner configuration, the response reports the values
        inherited from the organization's Copilot coding agent runner configuration, with 'configured_by' set to 'coding_agent'.

        Organization owners can use this endpoint.
        OAuth app tokens and personal access tokens (classic) need either the
        'manage_billing:copilot' or 'read:org' scope.
        GitHub App tokens and fine-grained personal access tokens are not supported.

        Endpoint: GET /orgs/{org}/copilot/code-review/runner
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotOrganizationCodeReviewRunner -Org 'github'

        Invokes GET /orgs/{org}/copilot/code-review/runner

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-organization-code-review-runner
        Category: copilot / copilot-code-review
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-runner-configuration-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationCodeReviewRunner.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotOrganizationCodeReviewRunner')]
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
            Path        = '/orgs/{org}/copilot/code-review/runner'
            OperationId = 'copilot/get-organization-code-review-runner'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
