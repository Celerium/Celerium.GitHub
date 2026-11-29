function New-GitHubActionsRemoveTokenForOrg {
<#
    .SYNOPSIS
        Create a remove token for an organization

    .DESCRIPTION
        The New-GitHubActionsRemoveTokenForOrg cmdlet invokes the POST method of the /orgs/{org}/actions/runners/remove-token endpoint (Create a remove token for an organization)

        Returns a token that you can pass to the 'config' script to remove a self-hosted runner from an organization. The token expires after one hour.

        For example, you can replace 'TOKEN' in the following example with the registration token provided by this endpoint to remove your self-hosted runner from an organization:

        ./config.sh remove --token TOKEN

        Authenticated users must have admin access to the organization to use this endpoint.

        OAuth tokens and personal access tokens (classic) need the'admin:org' scope to use this endpoint. If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: POST /orgs/{org}/actions/runners/remove-token
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubActionsRemoveTokenForOrg -Org 'github'

        Invokes POST /orgs/{org}/actions/runners/remove-token

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/create-remove-token-for-org
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-remove-token-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsRemoveTokenForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewActionsRemoveTokenForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/orgs/{org}/actions/runners/remove-token'
            OperationId = 'actions/create-remove-token-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a remove token for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
