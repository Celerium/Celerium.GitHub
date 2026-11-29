function Get-GitHubUserById {
<#
    .SYNOPSIS
        Get a user using their ID

    .DESCRIPTION
        The Get-GitHubUserById cmdlet invokes the GET method of the /user/{account_id} endpoint (Get a user using their ID)

        Provides publicly available information about someone with a GitHub account. This method takes their durable user 'ID' instead of their 'login', which can change over time.

        If you are requesting information about an Enterprise Managed User (https://docs.github.com/enterprise-cloud@latest/admin/managing-iam/understanding-iam-for-enterprises/about-enterprise-managed-users), or a GitHub App bot that is installed in an organization that uses Enterprise Managed Users, your requests must be authenticated as a user or GitHub App that has access to the organization to view that account's information. If you are not authorized, the request will return a '404 Not Found' status.

        The 'email' key in the following response is the publicly visible email address from your GitHub profile page (https://github.com/settings/profile). When setting up your profile, you can select a primary email address to be public which provides an email entry for this endpoint. If you do not set a public email address for 'email', then it will have a value of 'null'. You only see publicly visible email addresses when authenticated with GitHub. For more information, see Authentication (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#authentication).

        The Emails API enables you to list all of your email addresses, and toggle a primary email to be visible publicly. For more information, see Emails API (https://docs.github.com/rest/users/emails).

        Endpoint: GET /user/{account_id}
        API version: 2026-03-10

    .PARAMETER AccountId
        account_id parameter

        Path parameter [ account_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserById -AccountId 1

        Invokes GET /user/{account_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/get-by-id
        Category: users / users

    .LINK
        https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-a-user-using-their-id
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserById.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserById')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$AccountId,

        [string]$Accept
    )

    process {

        $PathMap = @{ AccountId = 'account_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/{account_id}'
            OperationId = 'users/get-by-id'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
