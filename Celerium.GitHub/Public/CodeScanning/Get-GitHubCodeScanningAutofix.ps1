function Get-GitHubCodeScanningAutofix {
<#
    .SYNOPSIS
        Get the status of an autofix for a code scanning alert

    .DESCRIPTION
        The Get-GitHubCodeScanningAutofix cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix endpoint (Get the status of an autofix for a code scanning alert)

        Gets the status and description of an autofix for a code scanning alert on the repository's default branch.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER AlertNumber
        The number that identifies an alert. You can find this at the end of the URL for a code scanning alert within GitHub, and in the 'number' field in the response from the 'GET /repos/{owner}/{repo}/code-scanning/alerts' operation.

        Path parameter [ alert_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeScanningAutofix -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1

        Invokes GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/get-autofix
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-status-of-an-autofix-for-a-code-scanning-alert
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAutofix.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeScanningAutofix')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AlertNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AlertNumber = 'alert_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix'
            OperationId = 'code-scanning/get-autofix'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
