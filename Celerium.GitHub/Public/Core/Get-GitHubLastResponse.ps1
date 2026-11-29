function Get-GitHubLastResponse {
<#
    .SYNOPSIS
        Gets the metadata of the last GitHub API response

    .DESCRIPTION
        The Get-GitHubLastResponse function returns the details of the last HTTP response received by
        Invoke-GitHubRequest (including failed requests)

        Properties: StatusCode, Method, Uri, RequestId, Timestamp, Headers &
        RateLimit (Limit, Remaining, Used, Reset as a UTC DateTime, Resource)

        Returns nothing when no request has been made yet

    .EXAMPLE
        Get-GitHubLastResponse

        Returns the last response metadata

    .EXAMPLE
        (Get-GitHubLastResponse).RateLimit.Remaining

        Returns the number of requests left in the current rate limit window

    .NOTES
        Aliases: Get-GHLastResponse

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Get-GitHubLastResponse.html
#>

    [CmdletBinding()]
    [Alias('Get-GHLastResponse')]
    param ()

    begin {}

    process {

        $Script:GitHubModuleLastResponse

    }

    end {}

}
