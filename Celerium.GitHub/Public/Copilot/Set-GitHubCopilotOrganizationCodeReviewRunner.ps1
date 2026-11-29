function Set-GitHubCopilotOrganizationCodeReviewRunner {
<#
    .SYNOPSIS
        Set the Copilot code review runner configuration for an organization

    .DESCRIPTION
        The Set-GitHubCopilotOrganizationCodeReviewRunner cmdlet invokes the PUT method of the /orgs/{org}/copilot/code-review/runner endpoint (Set the Copilot code review runner configuration for an organization)

        Sets the runner configuration that Copilot code review uses for an organization. After a successful
        update, Copilot code review uses its own runner configuration and 'configured_by' is 'code_review'.

        A 'labeled' runner requires at least one label in 'runner_labels' or a 'runner_group_name'. A 'standard'
        runner does not accept labels or a runner group. When 'allow_repository_customization' is omitted, the current
        effective value is kept. The whole request is validated before any change is made, so invalid input does not
        change the configuration.

        Organization owners can use this endpoint.
        OAuth app tokens and personal access tokens (classic) need either the
        'manage_billing:copilot' or 'admin:org' scope.
        GitHub App tokens and fine-grained personal access tokens are not supported.

        Endpoint: PUT /orgs/{org}/copilot/code-review/runner
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RunnerType
        The type of runner. 'standard' uses GitHub-hosted runners. 'labeled' uses runners that match the labels or runner group.

        Required unless -Body is used

        Body property [ runner_type ]

        Allowed values:
        'standard', 'labeled'

    .PARAMETER RunnerLabels
        The runner labels for a labeled runner.

        Body property [ runner_labels ]

    .PARAMETER RunnerGroupName
        The runner group for a labeled runner.

        Body property [ runner_group_name ]

    .PARAMETER AllowRepositoryCustomization
        Whether repositories can use their own runner configuration.

        Body property [ allow_repository_customization ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotOrganizationCodeReviewRunner -Org 'github' -RunnerType 'standard' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/copilot/code-review/runner

    .EXAMPLE
        Set-GitHubCopilotOrganizationCodeReviewRunner -Org 'github' -Body @{ runner_type = 'standard' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/set-organization-code-review-runner
        Category: copilot / copilot-code-review
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-runner-configuration-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotOrganizationCodeReviewRunner.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotOrganizationCodeReviewRunner')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('standard', 'labeled')]
        [string]$RunnerType,

        [string[]]$RunnerLabels,

        [string]$RunnerGroupName,

        [switch]$AllowRepositoryCustomization,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ RunnerType = 'runner_type'; RunnerLabels = 'runner_labels'; RunnerGroupName = 'runner_group_name'; AllowRepositoryCustomization = 'allow_repository_customization' }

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
            Method      = 'PUT'
            Path        = '/orgs/{org}/copilot/code-review/runner'
            OperationId = 'copilot/set-organization-code-review-runner'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set the Copilot code review runner configuration for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
