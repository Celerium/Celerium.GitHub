function Get-GitHubUserCheckBlocked {
<#
    .SYNOPSIS
        Check if a user is blocked by the authenticated user

    .DESCRIPTION
        The Get-GitHubUserCheckBlocked cmdlet invokes the GET method of the /user/blocks/{username} endpoint (Check if a user is blocked by the authenticated user)

        Returns a 204 if the given user is blocked by the authenticated user. Returns a 404 if the given user is not blocked by the authenticated user, or if the given user account has been identified as spam by GitHub.

        Endpoint: GET /user/blocks/{username}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserCheckBlocked -Username 'octocat'

        Invokes GET /user/blocks/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/check-blocked
        Category: users / blocking
        Not enabled for GitHub Apps
        Boolean endpoint: returns $true for a 204 response & $false for a 404 response

    .LINK
        https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckBlocked.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserCheckBlocked')]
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
            Path        = '/user/blocks/{username}'
            OperationId = 'users/check-blocked'
            PathParameters = $PathValues
            StatusCodeAsBoolean = $true
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
