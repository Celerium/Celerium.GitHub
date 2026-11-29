function Get-GitHubRepositoryClones {
<#
    .SYNOPSIS
        Get repository clones

    .DESCRIPTION
        The Get-GitHubRepositoryClones cmdlet invokes the GET method of the /repos/{owner}/{repo}/traffic/clones endpoint (Get repository clones)

        Get the total number of clones and breakdown per day or week for the last 14 days. Timestamps are aligned to UTC midnight of the beginning of the day or week. Week begins on Monday.

        Endpoint: GET /repos/{owner}/{repo}/traffic/clones
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Per
        The time frame to display results for.

        Query parameter [ per ]

        Default value: day

        Allowed values:
        'day', 'week'

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryClones -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/traffic/clones

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-clones
        Category: metrics / traffic

    .LINK
        https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-repository-clones
        https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryClones.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryClones')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [ValidateSet('day', 'week')]
        [string]$Per,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Per = 'per' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/traffic/clones'
            OperationId = 'repos/get-clones'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
