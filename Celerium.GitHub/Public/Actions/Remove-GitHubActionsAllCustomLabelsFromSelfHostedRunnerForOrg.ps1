function Remove-GitHubActionsAllCustomLabelsFromSelfHostedRunnerForOrg {
<#
    .SYNOPSIS
        Remove all custom labels from a self-hosted runner for an organization

    .DESCRIPTION
        The Remove-GitHubActionsAllCustomLabelsFromSelfHostedRunnerForOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/runners/{runner_id}/labels endpoint (Remove all custom labels from a self-hosted runner for an organization)

        Remove all custom labels from a self-hosted runner configured in an
        organization. Returns the remaining read-only labels from the runner.

        Authenticated users must have admin access to the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint. If the repository is private, the 'repo' scope is also required.

        Endpoint: DELETE /orgs/{org}/actions/runners/{runner_id}/labels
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
        Remove-GitHubActionsAllCustomLabelsFromSelfHostedRunnerForOrg -Org 'github' -RunnerId 1

        Invokes DELETE /orgs/{org}/actions/runners/{runner_id}/labels

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/remove-all-custom-labels-from-self-hosted-runner-for-org
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-all-custom-labels-from-a-self-hosted-runner-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsAllCustomLabelsFromSelfHostedRunnerForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsAllCustomLabelsFromSelfHostedRunnerForOrg')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/actions/runners/{runner_id}/labels'
            OperationId = 'actions/remove-all-custom-labels-from-self-hosted-runner-for-org'
            PathParameters = $PathValues
            PaginationProperty = 'labels'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove all custom labels from a self-hosted runner for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
