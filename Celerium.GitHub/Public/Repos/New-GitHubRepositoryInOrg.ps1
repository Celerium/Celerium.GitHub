function New-GitHubRepositoryInOrg {
<#
    .SYNOPSIS
        Create an organization repository

    .DESCRIPTION
        The New-GitHubRepositoryInOrg cmdlet invokes the POST method of the /orgs/{org}/repos endpoint (Create an organization repository)

        Creates a new repository in the specified organization. The authenticated user must be a member of the organization.

        OAuth app tokens and personal access tokens (classic) need the 'public_repo' or 'repo' scope to create a public repository, and 'repo' scope to create a private repository.

        Endpoint: POST /orgs/{org}/repos
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the repository.

        Required unless -Body is used

    .PARAMETER Description
        A short description of the repository.

    .PARAMETER Homepage
        A URL with more information about the repository.

    .PARAMETER Private
        Whether the repository is private.

    .PARAMETER Visibility
        The visibility of the repository.

        Allowed values:
        'public', 'private'

    .PARAMETER HasIssues
        Either 'true' to enable issues for this repository or 'false' to disable them.

        Body property [ has_issues ]

    .PARAMETER HasProjects
        Either 'true' to enable projects for this repository or 'false' to disable them. Note: If you're creating a repository in an organization that has disabled repository projects, the default is 'false', and if you pass 'true', the API returns an error.

        Body property [ has_projects ]

    .PARAMETER HasWiki
        Either 'true' to enable the wiki for this repository or 'false' to disable it.

        Body property [ has_wiki ]

    .PARAMETER HasDownloads
        Whether downloads are enabled.

        Body property [ has_downloads ]

    .PARAMETER IsTemplate
        Either 'true' to make this repo available as a template repository or 'false' to prevent it.

        Body property [ is_template ]

    .PARAMETER TeamId
        The id of the team that will be granted access to this repository. This is only valid when creating a repository in an organization.

        Body property [ team_id ]

    .PARAMETER AutoInit
        Pass 'true' to create an initial commit with empty README.

        Body property [ auto_init ]

    .PARAMETER GitignoreTemplate
        Desired language or platform .gitignore template (https://github.com/github/gitignore) to apply. Use the name of the template without the extension. For example, "Haskell".

        Body property [ gitignore_template ]

    .PARAMETER LicenseTemplate
        Choose an open source license template (https://choosealicense.com/) that best suits your needs, and then use the license keyword (https://docs.github.com/articles/licensing-a-repository/#searching-github-by-license-type) as the 'license_template' string. For example, "mit" or "mpl-2.0".

        Body property [ license_template ]

    .PARAMETER AllowSquashMerge
        Either 'true' to allow squash-merging pull requests, or 'false' to prevent squash-merging.

        Body property [ allow_squash_merge ]

    .PARAMETER AllowMergeCommit
        Either 'true' to allow merging pull requests with a merge commit, or 'false' to prevent merging pull requests with merge commits.

        Body property [ allow_merge_commit ]

    .PARAMETER AllowRebaseMerge
        Either 'true' to allow rebase-merging pull requests, or 'false' to prevent rebase-merging.

        Body property [ allow_rebase_merge ]

    .PARAMETER AllowAutoMerge
        Either 'true' to allow auto-merge on pull requests, or 'false' to disallow auto-merge.

        Body property [ allow_auto_merge ]

    .PARAMETER DeleteBranchOnMerge
        Either 'true' to allow automatically deleting head branches when pull requests are merged, or 'false' to prevent automatic deletion. The authenticated user must be an organization owner to set this property to 'true'.

        Body property [ delete_branch_on_merge ]

    .PARAMETER UseSquashPrTitleAsDefault
        Either 'true' to allow squash-merge commits to use pull request title, or 'false' to use commit message. This property is closing down. Please use 'squash_merge_commit_title' instead.

        Body property [ use_squash_pr_title_as_default ]

        This property is deprecated

    .PARAMETER SquashMergeCommitTitle
        Required when using 'squash_merge_commit_message'.

        The default value for a squash merge commit title:

        - 'PR_TITLE' - default to the pull request's title.
        - 'COMMIT_OR_PR_TITLE' - default to the commit's title (if only one commit) or the pull request's title (when more than one commit).

        Body property [ squash_merge_commit_title ]

        Allowed values:
        'PR_TITLE', 'COMMIT_OR_PR_TITLE'

    .PARAMETER SquashMergeCommitMessage
        The default value for a squash merge commit message:

        - 'PR_BODY' - default to the pull request's body.
        - 'COMMIT_MESSAGES' - default to the branch's commit messages.
        - 'BLANK' - default to a blank commit message.

        Body property [ squash_merge_commit_message ]

        Allowed values:
        'PR_BODY', 'COMMIT_MESSAGES', 'BLANK'

    .PARAMETER MergeCommitTitle
        Required when using 'merge_commit_message'.

        The default value for a merge commit title.

        - 'PR_TITLE' - default to the pull request's title.
        - 'MERGE_MESSAGE' - default to the classic title for a merge message (e.g., Merge pull request #123 from branch-name).

        Body property [ merge_commit_title ]

        Allowed values:
        'PR_TITLE', 'MERGE_MESSAGE'

    .PARAMETER MergeCommitMessage
        The default value for a merge commit message.

        - 'PR_TITLE' - default to the pull request's title.
        - 'PR_BODY' - default to the pull request's body.
        - 'BLANK' - default to a blank commit message.

        Body property [ merge_commit_message ]

        Allowed values:
        'PR_BODY', 'PR_TITLE', 'BLANK'

    .PARAMETER CustomProperties
        The custom properties for the new repository. The keys are the custom property names, and the values are the corresponding custom property values.

        Body property [ custom_properties ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryInOrg -Org 'github' -Name 'Hello-World' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/repos

    .EXAMPLE
        New-GitHubRepositoryInOrg -Org 'github' -Body @{ name = 'Hello-World' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-in-org
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-an-organization-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryInOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Description,

        [string]$Homepage,

        [switch]$Private,

        [ValidateSet('public', 'private')]
        [string]$Visibility,

        [switch]$HasIssues,

        [switch]$HasProjects,

        [switch]$HasWiki,

        [switch]$HasDownloads,

        [switch]$IsTemplate,

        [long]$TeamId,

        [switch]$AutoInit,

        [string]$GitignoreTemplate,

        [string]$LicenseTemplate,

        [switch]$AllowSquashMerge,

        [switch]$AllowMergeCommit,

        [switch]$AllowRebaseMerge,

        [switch]$AllowAutoMerge,

        [switch]$DeleteBranchOnMerge,

        [switch]$UseSquashPrTitleAsDefault,

        [ValidateSet('PR_TITLE', 'COMMIT_OR_PR_TITLE')]
        [string]$SquashMergeCommitTitle,

        [ValidateSet('PR_BODY', 'COMMIT_MESSAGES', 'BLANK')]
        [string]$SquashMergeCommitMessage,

        [ValidateSet('PR_TITLE', 'MERGE_MESSAGE')]
        [string]$MergeCommitTitle,

        [ValidateSet('PR_BODY', 'PR_TITLE', 'BLANK')]
        [string]$MergeCommitMessage,

        [object]$CustomProperties,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; Homepage = 'homepage'; Private = 'private'; Visibility = 'visibility'; HasIssues = 'has_issues'; HasProjects = 'has_projects'; HasWiki = 'has_wiki'; HasDownloads = 'has_downloads'; IsTemplate = 'is_template'; TeamId = 'team_id'; AutoInit = 'auto_init'; GitignoreTemplate = 'gitignore_template'; LicenseTemplate = 'license_template'; AllowSquashMerge = 'allow_squash_merge'; AllowMergeCommit = 'allow_merge_commit'; AllowRebaseMerge = 'allow_rebase_merge'; AllowAutoMerge = 'allow_auto_merge'; DeleteBranchOnMerge = 'delete_branch_on_merge'; UseSquashPrTitleAsDefault = 'use_squash_pr_title_as_default'; SquashMergeCommitTitle = 'squash_merge_commit_title'; SquashMergeCommitMessage = 'squash_merge_commit_message'; MergeCommitTitle = 'merge_commit_title'; MergeCommitMessage = 'merge_commit_message'; CustomProperties = 'custom_properties' }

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
            Method      = 'POST'
            Path        = '/orgs/{org}/repos'
            OperationId = 'repos/create-in-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an organization repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
