function New-GitHubActionsGenerateRunnerJitconfigForRepo {
<#
    .SYNOPSIS
        Create configuration for a just-in-time runner for a repository

    .DESCRIPTION
        The New-GitHubActionsGenerateRunnerJitconfigForRepo cmdlet invokes the POST method of the /repos/{owner}/{repo}/actions/runners/generate-jitconfig endpoint (Create configuration for a just-in-time runner for a repository)

        Generates a configuration that can be passed to the runner application at startup.

        The authenticated user must have admin access to the repository.

        OAuth tokens and personal access tokens (classic) need the'repo' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/actions/runners/generate-jitconfig
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Name
        The name of the new runner.

        Required unless -Body is used

    .PARAMETER RunnerGroupId
        The ID of the runner group to register the runner to.

        Required unless -Body is used

        Body property [ runner_group_id ]

    .PARAMETER Labels
        The names of the custom labels to add to the runner. Minimum items: 1. Maximum items: 100.

        Required unless -Body is used

    .PARAMETER WorkFolder
        The working directory to be used for job execution, relative to the runner install directory.

        Body property [ work_folder ]

        Default value: _work

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubActionsGenerateRunnerJitconfigForRepo -Owner 'octocat' -Repo 'Hello-World' -Name 'New runner' -RunnerGroupId 1 -Labels 'value1', 'value2' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/actions/runners/generate-jitconfig

    .EXAMPLE
        New-GitHubActionsGenerateRunnerJitconfigForRepo -Owner 'octocat' -Repo 'Hello-World' -Body @{ name = 'New runner' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/generate-runner-jitconfig-for-repo
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-configuration-for-a-just-in-time-runner-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsGenerateRunnerJitconfigForRepo.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewActionsGenerateRunnerJitconfigForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long]$RunnerGroupId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$Labels,

        [string]$WorkFolder,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Name = 'name'; RunnerGroupId = 'runner_group_id'; Labels = 'labels'; WorkFolder = 'work_folder' }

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
            Path        = '/repos/{owner}/{repo}/actions/runners/generate-jitconfig'
            OperationId = 'actions/generate-runner-jitconfig-for-repo'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create configuration for a just-in-time runner for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
