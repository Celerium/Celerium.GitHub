function Get-GitHubRepositoryReadmeInDirectory {
<#
    .SYNOPSIS
        Get a repository README for a directory

    .DESCRIPTION
        The Get-GitHubRepositoryReadmeInDirectory cmdlet invokes the GET method of the /repos/{owner}/{repo}/readme/{dir} endpoint (Get a repository README for a directory)

        Gets the README from a repository directory.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw file contents. This is the default if you do not specify a media type.
        - 'application/vnd.github.html+json': Returns the README in HTML. Markup languages are rendered to HTML using GitHub's open-source Markup library (https://github.com/github/markup).

        Endpoint: GET /repos/{owner}/{repo}/readme/{dir}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Dir
        The alternate path to look for a README file

        Path parameter [ dir ]

    .PARAMETER Ref
        The name of the commit/branch/tag. Default: the repository's default branch.

        Query parameter [ ref ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryReadmeInDirectory -Owner 'octocat' -Repo 'Hello-World' -Dir '<dir>'

        Invokes GET /repos/{owner}/{repo}/readme/{dir}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-readme-in-directory
        Category: repos / contents

    .LINK
        https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-a-repository-readme-for-a-directory
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryReadmeInDirectory.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryReadmeInDirectory')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Dir,

        [string]$Ref,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Dir = 'dir' }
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
            Path        = '/repos/{owner}/{repo}/readme/{dir}'
            OperationId = 'repos/get-readme-in-directory'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
