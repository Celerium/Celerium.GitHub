function Get-GitHubCodeScanningAlertInstances {
<#
    .SYNOPSIS
        List instances of a code scanning alert

    .DESCRIPTION
        The Get-GitHubCodeScanningAlertInstances cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/instances endpoint (List instances of a code scanning alert)

        Lists all instances of the specified code scanning alert.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/instances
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

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Ref
        The Git reference for the results you want to list. The 'ref' for a branch can be formatted either as 'refs/heads/<branch name>' or simply '<branch name>'. To reference a pull request use 'refs/pull/<number>/merge'.

        Query parameter [ ref ]

    .PARAMETER Pr
        The number of the pull request for the results you want to list.

        Query parameter [ pr ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeScanningAlertInstances -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1

        Invokes GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/instances

    .EXAMPLE
        Get-GitHubCodeScanningAlertInstances -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/list-alert-instances
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-instances-of-a-code-scanning-alert
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAlertInstances.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeScanningAlertInstances')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AlertNumber,

        [long]$Page,

        [long]$PerPage,

        [string]$Ref,

        [long]$Pr,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AlertNumber = 'alert_number' }
        $QueryMap = @{ Page = 'page'; PerPage = 'per_page'; Ref = 'ref'; Pr = 'pr' }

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
            Path        = '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/instances'
            OperationId = 'code-scanning/list-alert-instances'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
