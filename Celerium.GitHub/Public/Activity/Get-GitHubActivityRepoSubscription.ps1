function Get-GitHubActivityRepoSubscription {
<#
    .SYNOPSIS
        Get a repository subscription

    .DESCRIPTION
        The Get-GitHubActivityRepoSubscription cmdlet invokes the GET method of the /repos/{owner}/{repo}/subscription endpoint (Get a repository subscription)

        Gets information about whether the authenticated user is subscribed to the repository.

        Endpoint: GET /repos/{owner}/{repo}/subscription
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
        Get-GitHubActivityRepoSubscription -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/subscription

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/get-repo-subscription
        Category: activity / watching
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#get-a-repository-subscription
        https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityRepoSubscription.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActivityRepoSubscription')]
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
            Path        = '/repos/{owner}/{repo}/subscription'
            OperationId = 'activity/get-repo-subscription'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
