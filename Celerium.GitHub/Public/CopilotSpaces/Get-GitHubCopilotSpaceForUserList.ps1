function Get-GitHubCopilotSpaceForUserList {
<#
    .SYNOPSIS
        List Copilot Spaces for a user

    .DESCRIPTION
        The Get-GitHubCopilotSpaceForUserList cmdlet invokes the GET method of the /users/{username}/copilot-spaces endpoint (List Copilot Spaces for a user)

        Lists Copilot Spaces owned by a user. The authenticated user must have read access to the user's Copilot Spaces.

        Only Spaces that are readable by the authenticated user are returned. This includes the user's own spaces, and public user spaces when accessing another user's spaces.

        OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

        Endpoint: GET /users/{username}/copilot-spaces
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER PerPage
        The number of results per page (max 100).

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor.

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor.

        Query parameter [ after ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotSpaceForUserList -Username 'octocat'

        Invokes GET /users/{username}/copilot-spaces

    .EXAMPLE
        Get-GitHubCopilotSpaceForUserList -Username 'octocat' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/list-for-user
        Category: copilot-spaces / copilot-spaces
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#list-copilot-spaces-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceForUserList.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotSpaceForUserList')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [long]$PerPage,

        [string]$Before,

        [string]$After,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }
        $QueryMap = @{ PerPage = 'per_page'; Before = 'before'; After = 'after' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users/{username}/copilot-spaces'
            OperationId = 'copilot-spaces/list-for-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
