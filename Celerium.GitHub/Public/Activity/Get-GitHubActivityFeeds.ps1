function Get-GitHubActivityFeeds {
<#
    .SYNOPSIS
        Get feeds

    .DESCRIPTION
        The Get-GitHubActivityFeeds cmdlet invokes the GET method of the /feeds endpoint (Get feeds)

        Lists the feeds available to the authenticated user. The response provides a URL for each feed. You can then get a specific feed by sending a request to one of the feed URLs.

        - Timeline: The GitHub global public timeline
        - User: The public timeline for any user, using 'uri_template'. For more information, see "Hypermedia (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#hypermedia)."
        - Current user public: The public timeline for the authenticated user
        - Current user: The private timeline for the authenticated user
        - Current user actor: The private timeline for activity created by the authenticated user
        - Current user organizations: The private timeline for the organizations the authenticated user is a member of.
        - Security advisories: A collection of public announcements that provide information about security-related vulnerabilities in software on GitHub.

        By default, timeline resources are returned in JSON. You can specify the 'application/atom+xml' type in the 'Accept' header to return timeline resources in Atom format. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."
        [!NOTE]
        Private feeds are only returned when authenticating via Basic Auth (https://docs.github.com/rest/authentication/authenticating-to-the-rest-api#using-basic-authentication) since current feed URIs use the older, non revocable auth tokens.

        Endpoint: GET /feeds
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActivityFeeds

        Invokes GET /feeds

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/get-feeds
        Category: activity / feeds

    .LINK
        https://docs.github.com/rest/activity/feeds?apiVersion=2026-03-10#get-feeds
        https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityFeeds.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActivityFeeds')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/feeds'
            OperationId = 'activity/get-feeds'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
