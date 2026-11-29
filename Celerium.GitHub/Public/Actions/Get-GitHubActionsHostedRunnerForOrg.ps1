function Get-GitHubActionsHostedRunnerForOrg {
<#
    .SYNOPSIS
        Get a GitHub-hosted runner for an organization

    .DESCRIPTION
        The Get-GitHubActionsHostedRunnerForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/hosted-runners/{hosted_runner_id} endpoint (Get a GitHub-hosted runner for an organization)

        Gets a GitHub-hosted runner configured in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/hosted-runners/{hosted_runner_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER HostedRunnerId
        Unique identifier of the GitHub-hosted runner.

        Path parameter [ hosted_runner_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsHostedRunnerForOrg -Org 'github' -HostedRunnerId 1

        Invokes GET /orgs/{org}/actions/hosted-runners/{hosted_runner_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-hosted-runner-for-org
        Category: actions / hosted-runners

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-a-github-hosted-runner-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsHostedRunnerForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsHostedRunnerForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$HostedRunnerId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; HostedRunnerId = 'hosted_runner_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/actions/hosted-runners/{hosted_runner_id}'
            OperationId = 'actions/get-hosted-runner-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
