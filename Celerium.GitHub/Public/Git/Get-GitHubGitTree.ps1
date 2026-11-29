function Get-GitHubGitTree {
<#
    .SYNOPSIS
        Get a tree

    .DESCRIPTION
        The Get-GitHubGitTree cmdlet invokes the GET method of the /repos/{owner}/{repo}/git/trees/{tree_sha} endpoint (Get a tree)

        Returns a single tree using the SHA1 value or ref name for that tree.

        If 'truncated' is 'true' in the response then the number of items in the 'tree' array exceeded our maximum limit. If you need to fetch more items, use the non-recursive method of fetching trees, and fetch one sub-tree at a time.
        [!NOTE]
        The limit for the 'tree' array is 100,000 entries with a maximum size of 7 MB when using the 'recursive' parameter.

        Endpoint: GET /repos/{owner}/{repo}/git/trees/{tree_sha}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER TreeSha
        The SHA1 value or ref (branch or tag) name of the tree.

        Path parameter [ tree_sha ]

    .PARAMETER Recursive
        Setting this parameter to any value returns the objects or subtrees referenced by the tree specified in ':tree_sha'. For example, setting 'recursive' to any of the following will enable returning objects or subtrees: '0', '1', '"true"', and '"false"'. Omit this parameter to prevent recursively returning objects or subtrees.

        Query parameter [ recursive ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGitTree -Owner 'octocat' -Repo 'Hello-World' -TreeSha '<tree_sha>'

        Invokes GET /repos/{owner}/{repo}/git/trees/{tree_sha}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: git/get-tree
        Category: git / trees

    .LINK
        https://docs.github.com/rest/git/trees?apiVersion=2026-03-10#get-a-tree
        https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitTree.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGitTree')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TreeSha,

        [string]$Recursive,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; TreeSha = 'tree_sha' }
        $QueryMap = @{ Recursive = 'recursive' }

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
            Path        = '/repos/{owner}/{repo}/git/trees/{tree_sha}'
            OperationId = 'git/get-tree'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
