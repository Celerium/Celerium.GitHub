function Remove-GitHubActionsSelfHostedRunnerGroupFromOrg {
<#
    .SYNOPSIS
        Delete a self-hosted runner group from an organization

    .DESCRIPTION
        The Remove-GitHubActionsSelfHostedRunnerGroupFromOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/runner-groups/{runner_group_id} endpoint (Delete a self-hosted runner group from an organization)

        Deletes a self-hosted runner group for an organization.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}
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
        Remove-GitHubActionsSelfHostedRunnerGroupFromOrg -Org 'github' -RunnerGroupId 1

        Invokes DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/delete-self-hosted-runner-group-from-org
        Category: actions / self-hosted-runner-groups

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#delete-a-self-hosted-runner-group-from-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsSelfHostedRunnerGroupFromOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsSelfHostedRunnerGroupFromOrg')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/actions/runner-groups/{runner_group_id}'
            OperationId = 'actions/delete-self-hosted-runner-group-from-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a self-hosted runner group from an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
