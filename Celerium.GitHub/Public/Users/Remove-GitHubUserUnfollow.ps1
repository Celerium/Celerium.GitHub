function Remove-GitHubUserUnfollow {
<#
    .SYNOPSIS
        Unfollow a user

    .DESCRIPTION
        The Remove-GitHubUserUnfollow cmdlet invokes the DELETE method of the /user/following/{username} endpoint (Unfollow a user)

        OAuth app tokens and personal access tokens (classic) need the 'user:follow' scope to use this endpoint.

        Endpoint: DELETE /user/following/{username}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserUnfollow -Username 'octocat'

        Invokes DELETE /user/following/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/unfollow
        Category: users / followers
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#unfollow-a-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserUnfollow.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserUnfollow')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/following/{username}'
            OperationId = 'users/unfollow'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Unfollow a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
