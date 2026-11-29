function Set-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization {
<#
    .SYNOPSIS
        Set private repo fork PR workflow settings for an organization

    .DESCRIPTION
        The Set-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization cmdlet invokes the PUT method of the /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos endpoint (Set private repo fork PR workflow settings for an organization)

        Sets the settings for whether workflows from fork pull requests can run on private repositories in an organization.

        Endpoint: PUT /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RunWorkflowsFromForkPullRequests
        Whether workflows triggered by pull requests from forks are allowed to run on private repositories.

        Required unless -Body is used

        Body property [ run_workflows_from_fork_pull_requests ]

    .PARAMETER SendWriteTokensToWorkflows
        Whether GitHub Actions can create pull requests or submit approving pull request reviews from a workflow triggered by a fork pull request.

        Body property [ send_write_tokens_to_workflows ]

    .PARAMETER SendSecretsAndVariables
        Whether to make secrets and variables available to workflows triggered by pull requests from forks.

        Body property [ send_secrets_and_variables ]

    .PARAMETER RequireApprovalForForkPrWorkflows
        Whether workflows triggered by pull requests from forks require approval from a repository administrator to run.

        Body property [ require_approval_for_fork_pr_workflows ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization -Org 'github' -RunWorkflowsFromForkPullRequests -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos

    .EXAMPLE
        Set-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization -Org 'github' -Body @{ run_workflows_from_fork_pull_requests = $true }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-private-repo-fork-pr-workflows-settings-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-private-repo-fork-pr-workflow-settings-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SendSecretsAndVariables')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsPrivateRepoForkPrWorkflowsSettingsOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$RunWorkflowsFromForkPullRequests,

        [switch]$SendWriteTokensToWorkflows,

        [switch]$SendSecretsAndVariables,

        [switch]$RequireApprovalForForkPrWorkflows,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ RunWorkflowsFromForkPullRequests = 'run_workflows_from_fork_pull_requests'; SendWriteTokensToWorkflows = 'send_write_tokens_to_workflows'; SendSecretsAndVariables = 'send_secrets_and_variables'; RequireApprovalForForkPrWorkflows = 'require_approval_for_fork_pr_workflows' }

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
            Path        = '/orgs/{org}/actions/permissions/fork-pr-workflows-private-repos'
            OperationId = 'actions/set-private-repo-fork-pr-workflows-settings-organization'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set private repo fork PR workflow settings for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
