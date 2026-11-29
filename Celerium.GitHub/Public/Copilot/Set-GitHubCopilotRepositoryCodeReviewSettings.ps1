function Set-GitHubCopilotRepositoryCodeReviewSettings {
<#
    .SYNOPSIS
        Update Copilot code review settings for a repository

    .DESCRIPTION
        The Set-GitHubCopilotRepositoryCodeReviewSettings cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/copilot/code-review/settings endpoint (Update Copilot code review settings for a repository)

        Updates the Copilot code review settings for a repository. These settings tune how Copilot code review
        reviews pull requests in the repository. They do not enable Copilot code review, and they can be stored
        while an enterprise or organization policy disables Copilot code review.

        Omitted settings are not changed. Set 'review_effort' to 'inherit' to clear the repository's review effort
        so it inherits the effort from the organization, the enterprise, or GitHub's default. The whole request is
        validated before any change is made, so invalid input does not change any setting. Changes use the same
        audit logging and telemetry as the repository settings page.

        Repository administrators can use this endpoint.
        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: PATCH /repos/{owner}/{repo}/copilot/code-review/settings
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER ReviewEffort
        The review effort for the repository. Use 'inherit' to clear the repository's value. Only efforts listed in the settings' 'available_review_efforts' are accepted, and a rejected effort's error message lists them. For more information, see Review effort level (https://docs.github.com/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review#review-effort-level).

        Body property [ review_effort ]

    .PARAMETER SeverityFilter
        Which review comment severities Copilot code review leaves out. Can only be set when the severity filter is available for the repository.

        Body property [ severity_filter ]

        Allowed values:
        'no_filter', 'low', 'low_and_medium'

    .PARAMETER CustomInstructionsEnabled
        Whether reviews use the repository's custom instructions.

        Body property [ custom_instructions_enabled ]

    .PARAMETER McpEnabled
        Whether reviews can use MCP servers.

        Body property [ mcp_enabled ]

    .PARAMETER CrossRepoContextEnabled
        Whether reviews can use public repository search. Can only be set when the public repository search setting is available for the repository.

        Body property [ cross_repo_context_enabled ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotRepositoryCodeReviewSettings -Owner 'octocat' -Repo 'Hello-World'

        Invokes PATCH /repos/{owner}/{repo}/copilot/code-review/settings

    .EXAMPLE
        Set-GitHubCopilotRepositoryCodeReviewSettings -Owner 'octocat' -Repo 'Hello-World' -Body @{ review_effort = 'balanced' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/update-repository-code-review-settings
        Category: copilot / copilot-code-review

    .LINK
        https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#update-copilot-code-review-settings-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotRepositoryCodeReviewSettings.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotRepositoryCodeReviewSettings')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$ReviewEffort,

        [ValidateSet('no_filter', 'low', 'low_and_medium')]
        [string]$SeverityFilter,

        [switch]$CustomInstructionsEnabled,

        [switch]$McpEnabled,

        [switch]$CrossRepoContextEnabled,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ ReviewEffort = 'review_effort'; SeverityFilter = 'severity_filter'; CustomInstructionsEnabled = 'custom_instructions_enabled'; McpEnabled = 'mcp_enabled'; CrossRepoContextEnabled = 'cross_repo_context_enabled' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/copilot/code-review/settings'
            OperationId = 'copilot/update-repository-code-review-settings'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update Copilot code review settings for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
