function Get-GitHubCodespaceSecretsForAuthenticatedUser {
<#
    .SYNOPSIS
        List secrets for the authenticated user

    .DESCRIPTION
        The Get-GitHubCodespaceSecretsForAuthenticatedUser cmdlet invokes the GET method of the /user/codespaces/secrets endpoint (List secrets for the authenticated user)

        Lists all development environment secrets available for a user's codespaces without revealing their
        encrypted values.

        The authenticated user must have Codespaces access to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' or 'codespace:secrets' scope to use this endpoint.

        Endpoint: GET /user/codespaces/secrets
        API version: 2026-03-10

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespaceSecretsForAuthenticatedUser

        Invokes GET /user/codespaces/secrets

    .EXAMPLE
        Get-GitHubCodespaceSecretsForAuthenticatedUser -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/list-secrets-for-authenticated-user
        Category: codespaces / secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#list-secrets-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceSecretsForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespaceSecretsForAuthenticatedUser')]
    param (
        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/codespaces/secrets'
            OperationId = 'codespaces/list-secrets-for-authenticated-user'
            PaginationProperty = 'secrets'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
