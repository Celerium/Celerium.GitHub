function Get-GitHubActionsSelfHostedRunnerGroupForOrg {
<#
    .SYNOPSIS
        Get a self-hosted runner group for an organization

    .DESCRIPTION
        The Get-GitHubActionsSelfHostedRunnerGroupForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/runner-groups/{runner_group_id} endpoint (Get a self-hosted runner group for an organization)

        Gets a specific self-hosted runner group for an organization.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/runner-groups/{runner_group_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RunnerGroupId
        Unique identifier of the self-hosted runner group.

        Path parameter [ runner_group_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsSelfHostedRunnerGroupForOrg -Org 'github' -RunnerGroupId 1

        Invokes GET /orgs/{org}/actions/runner-groups/{runner_group_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-self-hosted-runner-group-for-org
        Category: actions / self-hosted-runner-groups

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#get-a-self-hosted-runner-group-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsSelfHostedRunnerGroupForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsSelfHostedRunnerGroupForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RunnerGroupId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RunnerGroupId = 'runner_group_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/actions/runner-groups/{runner_group_id}'
            OperationId = 'actions/get-self-hosted-runner-group-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
