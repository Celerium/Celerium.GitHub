function Get-GitHubUserByUsername {
<#
    .SYNOPSIS
        Get a user

    .DESCRIPTION
        The Get-GitHubUserByUsername cmdlet invokes the GET method of the /users/{username} endpoint (Get a user)

        Provides publicly available information about someone with a GitHub account.

        If the specified user has a private profile (https://docs.github.com/account-and-profile/concepts/personal-profile#private-profiles), the 'followers' and 'following' values are '0' unless the request is authenticated as that user. A request authenticated as the specified user returns the actual values even if the token has no OAuth scopes.

        The 'events_url' value is a URI template. Replace '{/privacy}' with '/public' to retrieve only public events. Omit it to retrieve public events and, when authenticated as the user, private events. For more information, see "List events for the authenticated user (https://docs.github.com/rest/activity/events#list-events-for-the-authenticated-user)."

        If you are requesting information about an Enterprise Managed User (https://docs.github.com/enterprise-cloud@latest/admin/managing-iam/understanding-iam-for-enterprises/about-enterprise-managed-users), or a GitHub App bot that is installed in an organization that uses Enterprise Managed Users, your requests must be authenticated as a user or GitHub App that has access to the organization to view that account's information. If you are not authorized, the request will return a '404 Not Found' status.

        The 'email' key in the following response is the publicly visible email address from your GitHub profile page (https://github.com/settings/profile). When setting up your profile, you can select a primary email address to be public which provides an email entry for this endpoint. If you do not set a public email address for 'email', then it will have a value of 'null'. You only see publicly visible email addresses when authenticated with GitHub. For more information, see Authentication (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#authentication).

        The Emails API enables you to list all of your email addresses, and toggle a primary email to be visible publicly. For more information, see Emails API (https://docs.github.com/rest/users/emails).

        Endpoint: GET /users/{username}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserByUsername -Username 'octocat'

        Invokes GET /users/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/get-by-username
        Category: users / users

    .LINK
        https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-a-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserByUsername.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserByUsername')]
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
            Path        = '/users/{username}'
            OperationId = 'users/get-by-username'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
