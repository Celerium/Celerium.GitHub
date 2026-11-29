function Set-GitHubRepositoryRelease {
<#
    .SYNOPSIS
        Update a release

    .DESCRIPTION
        The Set-GitHubRepositoryRelease cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/releases/{release_id} endpoint (Update a release)

        Users with push access to the repository can edit a release.
        [!NOTE]
        If the resolved target commit (the new value of 'target_commitish' if you are changing it, otherwise the existing target) adds or modifies any file under '.github/workflows/' relative to the repository's default branch, the authenticating token must be authorized to modify workflows. Otherwise, this endpoint returns '404 Not Found'; some authentication paths surface '403 Resource not accessible by integration' instead.

        OAuth app tokens and personal access tokens (classic) need the 'workflow' scope when the resolved target commit modifies workflow files. Fine-grained access tokens and GitHub App installation tokens also need the "Workflows" repository permission (write). The 'GITHUB_TOKEN' available to GitHub Actions cannot be authorized for this; for more information, see "Automatic token authentication (https://docs.github.com/actions/security-guides/automatic-token-authentication#permissions-for-the-github_token)".

        Endpoint: PATCH /repos/{owner}/{repo}/releases/{release_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER ReleaseId
        The unique identifier of the release.

        Path parameter [ release_id ]

    .PARAMETER TagName
        The name of the tag.

        Body property [ tag_name ]

    .PARAMETER TargetCommitish
        Specifies the commitish value that determines where the Git tag is created from. Can be any branch or commit SHA. Unused if the Git tag already exists. Default: the repository's default branch.

        Body property [ target_commitish ]

    .PARAMETER Name
        The name of the release.

    .PARAMETER BodyText
        Text describing the contents of the tag.

        Body property [ body ]

    .PARAMETER Draft
        'true' makes the release a draft, and 'false' publishes the release.

    .PARAMETER Prerelease
        'true' to identify the release as a prerelease, 'false' to identify the release as a full release.

    .PARAMETER MakeLatest
        Specifies whether this release should be set as the latest release for the repository. Drafts and prereleases cannot be set as latest. Defaults to 'true' for newly published releases. 'legacy' specifies that the latest release should be determined based on the release creation date and higher semantic version.

        Body property [ make_latest ]

        Default value: true

        Allowed values:
        'true', 'false', 'legacy'

    .PARAMETER DiscussionCategoryName
        If specified, a discussion of the specified category is created and linked to the release. The value must be a category that already exists in the repository. If there is already a discussion linked to the release, this parameter is ignored. For more information, see "Managing categories for discussions in your repository (https://docs.github.com/discussions/managing-discussions-for-your-community/managing-categories-for-discussions-in-your-repository)."

        Body property [ discussion_category_name ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryRelease -Owner 'octocat' -Repo 'Hello-World' -ReleaseId 1

        Invokes PATCH /repos/{owner}/{repo}/releases/{release_id}

    .EXAMPLE
        Set-GitHubRepositoryRelease -Owner 'octocat' -Repo 'Hello-World' -ReleaseId 1 -Body @{ tag_name = 'v1.0.0' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update-release
        Category: releases / releases

    .LINK
        https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#update-a-release
        https://celerium.github.io/Celerium.GitHub/site/Releases/Set-GitHubRepositoryRelease.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryRelease')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ReleaseId,

        [string]$TagName,

        [string]$TargetCommitish,

        [string]$Name,

        [string]$BodyText,

        [switch]$Draft,

        [switch]$Prerelease,

        [ValidateSet('true', 'false', 'legacy')]
        [string]$MakeLatest,

        [string]$DiscussionCategoryName,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; ReleaseId = 'release_id' }
        $BodyMap = @{ TagName = 'tag_name'; TargetCommitish = 'target_commitish'; Name = 'name'; BodyText = 'body'; Draft = 'draft'; Prerelease = 'prerelease'; MakeLatest = 'make_latest'; DiscussionCategoryName = 'discussion_category_name' }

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
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/releases/{release_id}'
            OperationId = 'repos/update-release'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a release')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
