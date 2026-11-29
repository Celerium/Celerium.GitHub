function Get-GitHubGitRef {
<#
    .SYNOPSIS
        Get a reference

    .DESCRIPTION
        The Get-GitHubGitRef cmdlet invokes the GET method of the /repos/{owner}/{repo}/git/ref/{ref} endpoint (Get a reference)

        Returns a single reference from your Git database. The ':ref' in the URL must be formatted as 'heads/<branch name>' for branches and 'tags/<tag name>' for tags. If the ':ref' doesn't match an existing ref, a '404' is returned.
        [!NOTE]
        You need to explicitly request a pull request (https://docs.github.com/rest/pulls/pulls#get-a-pull-request) to trigger a test merge commit, which checks the mergeability of pull requests. For more information, see "Checking mergeability of pull requests (https://docs.github.com/rest/guides/getting-started-with-the-git-database-api#checking-mergeability-of-pull-requests)".

        Endpoint: GET /repos/{owner}/{repo}/git/ref/{ref}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Ref
        The Git reference. For more information, see "Git References (https://git-scm.com/book/en/v2/Git-Internals-Git-References)" in the Git documentation.

        Path parameter [ ref ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGitRef -Owner 'octocat' -Repo 'Hello-World' -Ref 'heads/feature-a'

        Invokes GET /repos/{owner}/{repo}/git/ref/{ref}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: git/get-ref
        Category: git / refs

    .LINK
        https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#get-a-reference
        https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitRef.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGitRef')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Ref,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Ref = 'ref' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/git/ref/{ref}'
            OperationId = 'git/get-ref'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
