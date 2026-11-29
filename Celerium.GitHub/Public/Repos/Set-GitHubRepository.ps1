function Set-GitHubRepository {
<#
    .SYNOPSIS
        Update a repository

    .DESCRIPTION
        The Set-GitHubRepository cmdlet invokes the PATCH method of the /repos/{owner}/{repo} endpoint (Update a repository)

        Note: To edit a repository's topics, use the Replace all repository topics (https://docs.github.com/rest/repos/repos#replace-all-repository-topics) endpoint.

        Endpoint: PATCH /repos/{owner}/{repo}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Name
        The name of the repository.

    .PARAMETER Description
        A short description of the repository.

    .PARAMETER Homepage
        A URL with more information about the repository.

    .PARAMETER Private
        Either 'true' to make the repository private or 'false' to make it public. Default: 'false'.
        Note: You will get a '422' error if the organization restricts changing repository visibility (https://docs.github.com/articles/repository-permission-levels-for-an-organization#changing-the-visibility-of-repositories) to organization owners and a non-owner tries to change the value of private.

    .PARAMETER Visibility
        The visibility of the repository.

        Allowed values:
        'public', 'private'

    .PARAMETER SecurityAndAnalysis
        Specify which security and analysis features to enable or disable for the repository.

        To use this parameter, you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        For example, to enable GitHub Advanced Security, use this data in the body of the 'PATCH' request:
        '{ "security_and_analysis": {"advanced_security": { "status": "enabled" } } }'.

        You can check which security and analysis features are currently enabled by using a 'GET /repos/{owner}/{repo}' request.

        Body property [ security_and_analysis ]

    .PARAMETER HasIssues
        Either 'true' to enable issues for this repository or 'false' to disable them.

        Body property [ has_issues ]

    .PARAMETER HasProjects
        Either 'true' to enable projects for this repository or 'false' to disable them. Note: If you're creating a repository in an organization that has disabled repository projects, the default is 'false', and if you pass 'true', the API returns an error.

        Body property [ has_projects ]

    .PARAMETER HasWiki
        Either 'true' to enable the wiki for this repository or 'false' to disable it.

        Body property [ has_wiki ]

    .PARAMETER HasPullRequests
        Either 'true' to allow pull requests for this repository or 'false' to prevent pull requests.

        Body property [ has_pull_requests ]

    .PARAMETER PullRequestCreationPolicy
        The policy that controls who can create pull requests for this repository: 'all' or 'collaborators_only'.

        Body property [ pull_request_creation_policy ]

        Allowed values:
        'all', 'collaborators_only'

    .PARAMETER IsTemplate
        Either 'true' to make this repo available as a template repository or 'false' to prevent it.

        Body property [ is_template ]

    .PARAMETER DefaultBranch
        Updates the default branch for this repository.

        Body property [ default_branch ]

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
        Either 'true' to allow automatically deleting head branches when pull requests are merged, or 'false' to prevent automatic deletion.

        Body property [ delete_branch_on_merge ]

    .PARAMETER AllowUpdateBranch
        Either 'true' to always allow a pull request head branch that is behind its base branch to be updated even if it is not required to be up to date before merging, or false otherwise.

        Body property [ allow_update_branch ]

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

    .PARAMETER Archived
        Whether to archive this repository. 'false' will unarchive a previously archived repository.

    .PARAMETER AllowForking
        Either 'true' to allow private forks, or 'false' to prevent private forks.

        Body property [ allow_forking ]

    .PARAMETER WebCommitSignoffRequired
        Either 'true' to require contributors to sign off on web-based commits, or 'false' to not require contributors to sign off on web-based commits.

        Body property [ web_commit_signoff_required ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepository -Owner 'octocat' -Repo 'Hello-World'

        Invokes PATCH /repos/{owner}/{repo}

    .EXAMPLE
        Set-GitHubRepository -Owner 'octocat' -Repo 'Hello-World' -Body @{ name = 'Hello-World' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#update-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepository.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepository')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Name,

        [string]$Description,

        [string]$Homepage,

        [switch]$Private,

        [ValidateSet('public', 'private')]
        [string]$Visibility,

        [object]$SecurityAndAnalysis,

        [switch]$HasIssues,

        [switch]$HasProjects,

        [switch]$HasWiki,

        [switch]$HasPullRequests,

        [ValidateSet('all', 'collaborators_only')]
        [string]$PullRequestCreationPolicy,

        [switch]$IsTemplate,

        [string]$DefaultBranch,

        [switch]$AllowSquashMerge,

        [switch]$AllowMergeCommit,

        [switch]$AllowRebaseMerge,

        [switch]$AllowAutoMerge,

        [switch]$DeleteBranchOnMerge,

        [switch]$AllowUpdateBranch,

        [switch]$UseSquashPrTitleAsDefault,

        [ValidateSet('PR_TITLE', 'COMMIT_OR_PR_TITLE')]
        [string]$SquashMergeCommitTitle,

        [ValidateSet('PR_BODY', 'COMMIT_MESSAGES', 'BLANK')]
        [string]$SquashMergeCommitMessage,

        [ValidateSet('PR_TITLE', 'MERGE_MESSAGE')]
        [string]$MergeCommitTitle,

        [ValidateSet('PR_BODY', 'PR_TITLE', 'BLANK')]
        [string]$MergeCommitMessage,

        [switch]$Archived,

        [switch]$AllowForking,

        [switch]$WebCommitSignoffRequired,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; Homepage = 'homepage'; Private = 'private'; Visibility = 'visibility'; SecurityAndAnalysis = 'security_and_analysis'; HasIssues = 'has_issues'; HasProjects = 'has_projects'; HasWiki = 'has_wiki'; HasPullRequests = 'has_pull_requests'; PullRequestCreationPolicy = 'pull_request_creation_policy'; IsTemplate = 'is_template'; DefaultBranch = 'default_branch'; AllowSquashMerge = 'allow_squash_merge'; AllowMergeCommit = 'allow_merge_commit'; AllowRebaseMerge = 'allow_rebase_merge'; AllowAutoMerge = 'allow_auto_merge'; DeleteBranchOnMerge = 'delete_branch_on_merge'; AllowUpdateBranch = 'allow_update_branch'; UseSquashPrTitleAsDefault = 'use_squash_pr_title_as_default'; SquashMergeCommitTitle = 'squash_merge_commit_title'; SquashMergeCommitMessage = 'squash_merge_commit_message'; MergeCommitTitle = 'merge_commit_title'; MergeCommitMessage = 'merge_commit_message'; Archived = 'archived'; AllowForking = 'allow_forking'; WebCommitSignoffRequired = 'web_commit_signoff_required' }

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
            Path        = '/repos/{owner}/{repo}'
            OperationId = 'repos/update'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
