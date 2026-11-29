function Get-GitHubUserCheckFollowingForUser {
<#
    .SYNOPSIS
        Check if a user follows another user

    .DESCRIPTION
        The Get-GitHubUserCheckFollowingForUser cmdlet invokes the GET method of the /users/{username}/following/{target_user} endpoint (Check if a user follows another user)

        Endpoint: GET /users/{username}/following/{target_user}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER TargetUser
        The target_user value of the request

        Path parameter [ target_user ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserCheckFollowingForUser -Username 'octocat' -TargetUser '<target_user>'

        Invokes GET /users/{username}/following/{target_user}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/check-following-for-user
        Category: users / followers
        Boolean endpoint: returns $true for a 204 response & $false for a 404 response

    .LINK
        https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-user-follows-another-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckFollowingForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserCheckFollowingForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TargetUser,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; TargetUser = 'target_user' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users/{username}/following/{target_user}'
            OperationId = 'users/check-following-for-user'
            PathParameters = $PathValues
            StatusCodeAsBoolean = $true
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
