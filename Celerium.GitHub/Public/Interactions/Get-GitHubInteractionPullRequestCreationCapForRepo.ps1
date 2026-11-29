function Get-GitHubInteractionPullRequestCreationCapForRepo {
<#
    .SYNOPSIS
        Get pull request creation cap for a repository

    .DESCRIPTION
        The Get-GitHubInteractionPullRequestCreationCapForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap endpoint (Get pull request creation cap for a repository)

        Gets the pull request creation cap configuration for a repository.
        The cap limits the number of open pull requests a user can have at one time.

        Only users with admin access to the repository can view the cap configuration.

        Endpoint: GET /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap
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
        Get-GitHubInteractionPullRequestCreationCapForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/get-pull-request-creation-cap-for-repo
        Category: interactions / repos

    .LINK
        https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestCreationCapForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHInteractionPullRequestCreationCapForRepo')]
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
            Path        = '/repos/{owner}/{repo}/interaction-limits/pulls/creation-cap'
            OperationId = 'interactions/get-pull-request-creation-cap-for-repo'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
