function Get-GitHubSecretScanningScanHistory {
<#
    .SYNOPSIS
        Get secret scanning scan history for a repository

    .DESCRIPTION
        The Get-GitHubSecretScanningScanHistory cmdlet invokes the GET method of the /repos/{owner}/{repo}/secret-scanning/scan-history endpoint (Get secret scanning scan history for a repository)

        Lists the latest default incremental and backfill scans by type for a repository.
        [!NOTE]
        This endpoint requires GitHub Advanced Security (https://docs.github.com/get-started/learning-about-github/about-github-advanced-security).

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'security_events' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Endpoint: GET /repos/{owner}/{repo}/secret-scanning/scan-history
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecretScanningScanHistory -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/secret-scanning/scan-history

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/get-scan-history
        Category: secret-scanning / secret-scanning

    .LINK
        https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-secret-scanning-scan-history-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningScanHistory.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecretScanningScanHistory')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/secret-scanning/scan-history'
            OperationId = 'secret-scanning/get-scan-history'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
