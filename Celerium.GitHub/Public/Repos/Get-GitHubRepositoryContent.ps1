function Get-GitHubRepositoryContent {
<#
    .SYNOPSIS
        Get repository content

    .DESCRIPTION
        The Get-GitHubRepositoryContent cmdlet invokes the GET method of the /repos/{owner}/{repo}/contents/{path} endpoint (Get repository content)

        Gets the contents of a file or directory in a repository. Specify the file path or directory with the 'path' parameter. If you omit the 'path' parameter, you will receive the contents of the repository's root directory.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw file contents for files and symlinks.
        - 'application/vnd.github.html+json': Returns the file contents in HTML. Markup languages are rendered to HTML using GitHub's open-source Markup library (https://github.com/github/markup).
        - 'application/vnd.github.object+json': Returns the contents in a consistent object format regardless of the content type. For example, instead of an array of objects for a directory, the response will be an object with an 'entries' attribute containing the array of objects.

        If the content is a directory: The response will be an array of objects, one object for each item in the directory.

        If the content is a symlink and the symlink's target is a normal file in the repository, then the API responds with the content of the file. Otherwise, the API responds with an object describing the symlink itself.

        If the content is a submodule, the 'submodule_git_url' field identifies the location of the submodule repository, and the 'sha' identifies a specific commit within the submodule repository. Git uses the given URL when cloning the submodule repository, and checks out the submodule at that specific commit. If the submodule repository is not hosted on github.com, the Git URLs ('git_url' and '_links["git"]') and the github.com URLs ('html_url' and '_links["html"]') will have null values.

        Notes:

        - To get a repository's contents recursively, you can recursively get the tree (https://docs.github.com/rest/git/trees#get-a-tree).
        - This API has an upper limit of 1,000 files for a directory. If you need to retrieve
        more files, use the Git Trees API (https://docs.github.com/rest/git/trees#get-a-tree).
        - Download URLs expire and are meant to be used just once. To ensure the download URL does not expire, please use the contents API to obtain a fresh download URL for each download.
        - If the requested file's size is:
        - 1 MB or smaller: All features of this endpoint are supported.
        - Between 1-100 MB: Only the 'raw' or 'object' custom media types are supported. Both will work as normal, except that when using the 'object' media type, the 'content' field will be an empty
        string and the 'encoding' field will be '"none"'. To get the contents of these larger files, use the 'raw' media type.
        - Greater than 100 MB: This endpoint is not supported.

        Endpoint: GET /repos/{owner}/{repo}/contents/{path}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Path
        path parameter

        Path parameter [ path ]

    .PARAMETER Ref
        The name of the commit/branch/tag. Default: the repository's default branch.

        Query parameter [ ref ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryContent -Owner 'octocat' -Repo 'Hello-World' -Path '<path>'

        Invokes GET /repos/{owner}/{repo}/contents/{path}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-content
        Category: repos / contents

    .LINK
        https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-repository-content
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryContent.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryContent')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Path,

        [string]$Ref,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Path = 'path' }
        $QueryMap = @{ Ref = 'ref' }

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
            Path        = '/repos/{owner}/{repo}/contents/{path}'
            OperationId = 'repos/get-content'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
