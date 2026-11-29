function New-GitHubActionsWorkflowDispatch {
<#
    .SYNOPSIS
        Create a workflow dispatch event

    .DESCRIPTION
        The New-GitHubActionsWorkflowDispatch cmdlet invokes the POST method of the /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches endpoint (Create a workflow dispatch event)

        You can use this endpoint to manually trigger a GitHub Actions workflow run. You can replace 'workflow_id' with the workflow file name. For example, you could use 'main.yaml'.

        You must configure your GitHub Actions workflow to run when the 'workflow_dispatch' webhook (/developers/webhooks-and-events/webhook-events-and-payloads#workflow_dispatch) event occurs. The 'inputs' are configured in the workflow file. For more information about how to configure the 'workflow_dispatch' event in the workflow file, see "Events that trigger workflows (/actions/reference/events-that-trigger-workflows#workflow_dispatch)."

        OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER WorkflowId
        The ID of the workflow. You can also pass the workflow file name as a string.

        Path parameter [ workflow_id ]

    .PARAMETER Ref
        The git reference for the workflow. The reference can be a branch or tag name.

        Required unless -Body is used

    .PARAMETER Inputs
        Input keys and values configured in the workflow file. The maximum number of properties is 25. Any default properties configured in the workflow file will be used when 'inputs' are omitted.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubActionsWorkflowDispatch -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' } -Ref 'topic-branch' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches

    .EXAMPLE
        New-GitHubActionsWorkflowDispatch -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' } -Body @{ ref = 'topic-branch' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/create-workflow-dispatch
        Category: actions / workflows

    .LINK
        https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#create-a-workflow-dispatch-event
        https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsWorkflowDispatch.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewActionsWorkflowDispatch')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [object]$WorkflowId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Ref,

        [object]$Inputs,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; WorkflowId = 'workflow_id' }
        $BodyMap = @{ Ref = 'ref'; Inputs = 'inputs' }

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
            Path        = '/repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches'
            OperationId = 'actions/create-workflow-dispatch'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a workflow dispatch event')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
