function Get-GitHubCodeQualityFinding {
<#
    .SYNOPSIS
        Get a code quality finding

    .DESCRIPTION
        The Get-GitHubCodeQualityFinding cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-quality/findings/{finding_number} endpoint (Get a code quality finding)

        Gets a single code quality finding.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: GET /repos/{owner}/{repo}/code-quality/findings/{finding_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER FindingNumber
        The number that identifies a finding.

        Path parameter [ finding_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeQualityFinding -Owner 'octocat' -Repo 'Hello-World' -FindingNumber 1

        Invokes GET /repos/{owner}/{repo}/code-quality/findings/{finding_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-quality/get-finding
        Category: code-quality / code-quality

    .LINK
        https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#get-a-code-quality-finding
        https://celerium.github.io/Celerium.GitHub/site/CodeQuality/Get-GitHubCodeQualityFinding.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeQualityFinding')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$FindingNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; FindingNumber = 'finding_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/code-quality/findings/{finding_number}'
            OperationId = 'code-quality/get-finding'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
