function Get-GitHubActionsSelfHostedRunnerForOrg {
<#
    .SYNOPSIS
        Get a self-hosted runner for an organization

    .DESCRIPTION
        The Get-GitHubActionsSelfHostedRunnerForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/runners/{runner_id} endpoint (Get a self-hosted runner for an organization)

        Gets a specific self-hosted runner configured in an organization.

        Authenticated users must have admin access to the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint. If the repository is private, the 'repo' scope is also required.

        Endpoint: GET /orgs/{org}/actions/runners/{runner_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RunnerId
        Unique identifier of the self-hosted runner.

        Path parameter [ runner_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsSelfHostedRunnerForOrg -Org 'github' -RunnerId 1

        Invokes GET /orgs/{org}/actions/runners/{runner_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-self-hosted-runner-for-org
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-a-self-hosted-runner-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsSelfHostedRunnerForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsSelfHostedRunnerForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RunnerId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RunnerId = 'runner_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/actions/runners/{runner_id}'
            OperationId = 'actions/get-self-hosted-runner-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
