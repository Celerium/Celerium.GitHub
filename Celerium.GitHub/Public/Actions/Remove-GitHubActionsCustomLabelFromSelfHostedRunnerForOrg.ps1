function Remove-GitHubActionsCustomLabelFromSelfHostedRunnerForOrg {
<#
    .SYNOPSIS
        Remove a custom label from a self-hosted runner for an organization

    .DESCRIPTION
        The Remove-GitHubActionsCustomLabelFromSelfHostedRunnerForOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/runners/{runner_id}/labels/{name} endpoint (Remove a custom label from a self-hosted runner for an organization)

        Remove a custom label from a self-hosted runner configured
        in an organization. Returns the remaining labels from the runner.

        This endpoint returns a '404 Not Found' status if the custom label is not
        present on the runner.

        Authenticated users must have admin access to the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint. If the repository is private, the 'repo' scope is also required.

        Endpoint: DELETE /orgs/{org}/actions/runners/{runner_id}/labels/{name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RunnerId
        Unique identifier of the self-hosted runner.

        Path parameter [ runner_id ]

    .PARAMETER Name
        The name of a self-hosted runner's custom label.

        Path parameter [ name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubActionsCustomLabelFromSelfHostedRunnerForOrg -Org 'github' -RunnerId 1 -Name '<name>'

        Invokes DELETE /orgs/{org}/actions/runners/{runner_id}/labels/{name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/remove-custom-label-from-self-hosted-runner-for-org
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-a-custom-label-from-a-self-hosted-runner-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsCustomLabelFromSelfHostedRunnerForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsCustomLabelFromSelfHostedRunnerForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RunnerId,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RunnerId = 'runner_id'; Name = 'name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/actions/runners/{runner_id}/labels/{name}'
            OperationId = 'actions/remove-custom-label-from-self-hosted-runner-for-org'
            PathParameters = $PathValues
            PaginationProperty = 'labels'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove a custom label from a self-hosted runner for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
