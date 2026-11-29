function Get-GitHubLicenseForRepo {
<#
    .SYNOPSIS
        Get the license for a repository

    .DESCRIPTION
        The Get-GitHubLicenseForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/license endpoint (Get the license for a repository)

        This method returns the contents of the repository's license file, if one is detected.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw contents of the license.
        - 'application/vnd.github.html+json': Returns the license contents in HTML. Markup languages are rendered to HTML using GitHub's open-source Markup library (https://github.com/github/markup).

        Endpoint: GET /repos/{owner}/{repo}/license
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Ref
        The Git reference for the results you want to list. The 'ref' for a branch can be formatted either as 'refs/heads/<branch name>' or simply '<branch name>'. To reference a pull request use 'refs/pull/<number>/merge'.

        Query parameter [ ref ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubLicenseForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/license

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: licenses/get-for-repo
        Category: licenses / licenses

    .LINK
        https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-the-license-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicenseForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHLicenseForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Ref,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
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
            Path        = '/repos/{owner}/{repo}/license'
            OperationId = 'licenses/get-for-repo'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
