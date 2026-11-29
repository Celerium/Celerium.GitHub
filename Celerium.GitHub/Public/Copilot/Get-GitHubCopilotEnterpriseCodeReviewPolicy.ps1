function Get-GitHubCopilotEnterpriseCodeReviewPolicy {
<#
    .SYNOPSIS
        Get the Copilot code review policy for an enterprise

    .DESCRIPTION
        The Get-GitHubCopilotEnterpriseCodeReviewPolicy cmdlet invokes the GET method of the /enterprises/{enterprise}/copilot/policies/code-review endpoint (Get the Copilot code review policy for an enterprise)

        Gets the configured Copilot code review policy for an enterprise.
        This does not return a user's effective access, preview approval controls, or automatic-review rulesets.

        Enterprise owners and users with the 'read_enterprise_ai_controls' permission can use this endpoint.
        OAuth app tokens and personal access tokens (classic) need the 'read:enterprise' scope.
        GitHub App tokens and fine-grained personal access tokens are not supported.

        Endpoint: GET /enterprises/{enterprise}/copilot/policies/code-review
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotEnterpriseCodeReviewPolicy -Enterprise '<enterprise>'

        Invokes GET /enterprises/{enterprise}/copilot/policies/code-review

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-enterprise-code-review-policy
        Category: copilot / copilot-code-review
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotEnterpriseCodeReviewPolicy.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotEnterpriseCodeReviewPolicy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/enterprises/{enterprise}/copilot/policies/code-review'
            OperationId = 'copilot/get-enterprise-code-review-policy'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
