function Get-GitHubCodeQualitySetup {
<#
    .SYNOPSIS
        Get a code quality setup configuration

    .DESCRIPTION
        The Get-GitHubCodeQualitySetup cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-quality/setup endpoint (Get a code quality setup configuration)

        Gets a code quality setup configuration.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: GET /repos/{owner}/{repo}/code-quality/setup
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
        Get-GitHubCodeQualitySetup -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/code-quality/setup

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-quality/get-setup
        Category: code-quality / code-quality

    .LINK
        https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#get-a-code-quality-setup-configuration
        https://celerium.github.io/Celerium.GitHub/site/CodeQuality/Get-GitHubCodeQualitySetup.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeQualitySetup')]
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
            Path        = '/repos/{owner}/{repo}/code-quality/setup'
            OperationId = 'code-quality/get-setup'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
