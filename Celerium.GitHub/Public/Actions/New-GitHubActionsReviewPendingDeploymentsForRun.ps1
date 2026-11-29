function New-GitHubActionsReviewPendingDeploymentsForRun {
<#
    .SYNOPSIS
        Review pending deployments for a workflow run

    .DESCRIPTION
        The New-GitHubActionsReviewPendingDeploymentsForRun cmdlet invokes the POST method of the /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments endpoint (Review pending deployments for a workflow run)

        Approve or reject pending deployments that are waiting on approval by a required reviewer.

        Required reviewers with read access to the repository contents and deployments can use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER RunId
        The unique identifier of the workflow run.

        Path parameter [ run_id ]

    .PARAMETER EnvironmentIds
        The list of environment ids to approve or reject

        Required unless -Body is used

        Body property [ environment_ids ]

    .PARAMETER State
        Whether to approve or reject deployment to the specified environments.

        Required unless -Body is used

        Allowed values:
        'approved', 'rejected'

    .PARAMETER Comment
        A comment to accompany the deployment review

        Required unless -Body is used

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubActionsReviewPendingDeploymentsForRun -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -EnvironmentIds 1, 2 -State 'approved' -Comment 'Ship it!' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments

    .EXAMPLE
        New-GitHubActionsReviewPendingDeploymentsForRun -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -Body @{ environment_ids = 1, 2 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/review-pending-deployments-for-run
        Category: actions / workflow-runs
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#review-pending-deployments-for-a-workflow-run
        https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsReviewPendingDeploymentsForRun.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewActionsReviewPendingDeploymentsForRun')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RunId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long[]]$EnvironmentIds,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('approved', 'rejected')]
        [string]$State,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Comment,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunId = 'run_id' }
        $BodyMap = @{ EnvironmentIds = 'environment_ids'; State = 'state'; Comment = 'comment' }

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
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments'
            OperationId = 'actions/review-pending-deployments-for-run'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Review pending deployments for a workflow run')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
