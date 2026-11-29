function Set-GitHubRepositoryInformationAboutPagesSite {
<#
    .SYNOPSIS
        Update information about a GitHub Pages site

    .DESCRIPTION
        The Set-GitHubRepositoryInformationAboutPagesSite cmdlet invokes the PUT method of the /repos/{owner}/{repo}/pages endpoint (Update information about a GitHub Pages site)

        Updates information for a GitHub Pages site. For more information, see "About GitHub Pages (/github/working-with-github-pages/about-github-pages).

        The authenticated user must be a repository administrator, maintainer, or have the 'manage GitHub Pages settings' permission.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: PUT /repos/{owner}/{repo}/pages
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Cname
        Specify a custom domain for the repository. Sending a 'null' value will remove the custom domain. For more about custom domains, see "Using a custom domain with GitHub Pages (https://docs.github.com/pages/configuring-a-custom-domain-for-your-github-pages-site)."

    .PARAMETER HttpsEnforced
        Specify whether HTTPS should be enforced for the repository.

        Body property [ https_enforced ]

    .PARAMETER BuildType
        The process by which the GitHub Pages site will be built. 'workflow' means that the site is built by a custom GitHub Actions workflow. 'legacy' means that the site is built by GitHub when changes are pushed to a specific branch.

        Body property [ build_type ]

        Allowed values:
        'legacy', 'workflow'

    .PARAMETER Source
        Update the source for the repository. Must include the branch name, and may optionally specify the subdirectory '/docs'. Possible values are '"gh-pages"', '"master"', and '"master /docs"'.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryInformationAboutPagesSite -Owner 'octocat' -Repo 'Hello-World'

        Invokes PUT /repos/{owner}/{repo}/pages

    .EXAMPLE
        Set-GitHubRepositoryInformationAboutPagesSite -Owner 'octocat' -Repo 'Hello-World' -Body @{ cname = 'octocatblog.com' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update-information-about-pages-site
        Category: pages / pages

    .LINK
        https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#update-information-about-a-apiname-pages-site
        https://celerium.github.io/Celerium.GitHub/site/Pages/Set-GitHubRepositoryInformationAboutPagesSite.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryInformationAboutPagesSite')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Cname,

        [switch]$HttpsEnforced,

        [ValidateSet('legacy', 'workflow')]
        [string]$BuildType,

        [object]$Source,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Cname = 'cname'; HttpsEnforced = 'https_enforced'; BuildType = 'build_type'; Source = 'source' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            elseif ($null -ne $RequestBody) { throw 'The -Body value must be a hashtable or object when it is combined with other body parameters' }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/repos/{owner}/{repo}/pages'
            OperationId = 'repos/update-information-about-pages-site'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Update information about a GitHub Pages site')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
