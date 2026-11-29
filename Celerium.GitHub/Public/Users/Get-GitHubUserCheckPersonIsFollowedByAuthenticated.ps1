function Get-GitHubUserCheckPersonIsFollowedByAuthenticated {
<#
    .SYNOPSIS
        Check if a person is followed by the authenticated user

    .DESCRIPTION
        The Get-GitHubUserCheckPersonIsFollowedByAuthenticated cmdlet invokes the GET method of the /user/following/{username} endpoint (Check if a person is followed by the authenticated user)

        Endpoint: GET /user/following/{username}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserCheckPersonIsFollowedByAuthenticated -Username 'octocat'

        Invokes GET /user/following/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/check-person-is-followed-by-authenticated
        Category: users / followers
        Not enabled for GitHub Apps
        Boolean endpoint: returns $true for a 204 response & $false for a 404 response

    .LINK
        https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-person-is-followed-by-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckPersonIsFollowedByAuthenticated.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserCheckPersonIsFollowedByAuthenticated')]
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
            Method      = 'GET'
            Path        = '/user/following/{username}'
            OperationId = 'users/check-person-is-followed-by-authenticated'
            PathParameters = $PathValues
            StatusCodeAsBoolean = $true
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
