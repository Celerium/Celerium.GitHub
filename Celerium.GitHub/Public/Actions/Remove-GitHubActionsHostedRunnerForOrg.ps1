function Remove-GitHubActionsHostedRunnerForOrg {
<#
    .SYNOPSIS
        Delete a GitHub-hosted runner for an organization

    .DESCRIPTION
        The Remove-GitHubActionsHostedRunnerForOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/hosted-runners/{hosted_runner_id} endpoint (Delete a GitHub-hosted runner for an organization)

        Deletes a GitHub-hosted runner for an organization.

        Endpoint: DELETE /orgs/{org}/actions/hosted-runners/{hosted_runner_id}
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
        Remove-GitHubActionsHostedRunnerForOrg -Org 'github' -HostedRunnerId 1

        Invokes DELETE /orgs/{org}/actions/hosted-runners/{hosted_runner_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/delete-hosted-runner-for-org
        Category: actions / hosted-runners
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-a-github-hosted-runner-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsHostedRunnerForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsHostedRunnerForOrg')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/actions/hosted-runners/{hosted_runner_id}'
            OperationId = 'actions/delete-hosted-runner-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a GitHub-hosted runner for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
