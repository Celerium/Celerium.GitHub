function New-GitHubActionsAddCustomLabelsToSelfHostedRunnerForRepo {
<#
    .SYNOPSIS
        Add custom labels to a self-hosted runner for a repository

    .DESCRIPTION
        The New-GitHubActionsAddCustomLabelsToSelfHostedRunnerForRepo cmdlet invokes the POST method of the /repos/{owner}/{repo}/actions/runners/{runner_id}/labels endpoint (Add custom labels to a self-hosted runner for a repository)

        Adds custom labels to a self-hosted runner configured in a repository.

        Authenticated users must have admin access to the organization to use this endpoint.

        OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/actions/runners/{runner_id}/labels
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER RunnerId
        Unique identifier of the self-hosted runner.

        Path parameter [ runner_id ]

    .PARAMETER Labels
        The names of the custom labels to add to the runner.

        Required unless -Body is used

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubActionsAddCustomLabelsToSelfHostedRunnerForRepo -Owner 'octocat' -Repo 'Hello-World' -RunnerId 1 -Labels 'value1', 'value2' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/actions/runners/{runner_id}/labels

    .EXAMPLE
        New-GitHubActionsAddCustomLabelsToSelfHostedRunnerForRepo -Owner 'octocat' -Repo 'Hello-World' -RunnerId 1 -Body @{ labels = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/add-custom-labels-to-self-hosted-runner-for-repo
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#add-custom-labels-to-a-self-hosted-runner-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsAddCustomLabelsToSelfHostedRunnerForRepo.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewActionsAddCustomLabelsToSelfHostedRunnerForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RunnerId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$Labels,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunnerId = 'runner_id' }
        $BodyMap = @{ Labels = 'labels' }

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
            Path        = '/repos/{owner}/{repo}/actions/runners/{runner_id}/labels'
            OperationId = 'actions/add-custom-labels-to-self-hosted-runner-for-repo'
            PathParameters = $PathValues
            PaginationProperty = 'labels'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add custom labels to a self-hosted runner for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
