function New-GitHubRepositoryForAuthenticatedUser {
<#
    .SYNOPSIS
        Create a repository for the authenticated user

    .DESCRIPTION
        The New-GitHubRepositoryForAuthenticatedUser cmdlet invokes the POST method of the /user/repos endpoint (Create a repository for the authenticated user)

        Creates a new repository for the authenticated user.

        OAuth app tokens and personal access tokens (classic) need the 'public_repo' or 'repo' scope to create a public repository, and 'repo' scope to create a private repository.

        Endpoint: POST /user/repos
        API version: 2026-03-10

    .PARAMETER Name
        The name of the repository.

        Required unless -Body is used

    .PARAMETER Description
        A short description of the repository.

    .PARAMETER Homepage
        A URL with more information about the repository.

    .PARAMETER Private
        Whether the repository is private.

    .PARAMETER HasIssues
        Whether issues are enabled.

        Body property [ has_issues ]

    .PARAMETER HasProjects
        Whether projects are enabled.

        Body property [ has_projects ]

    .PARAMETER HasWiki
        Whether the wiki is enabled.

        Body property [ has_wiki ]

    .PARAMETER HasDiscussions
        Whether discussions are enabled.

        Body property [ has_discussions ]

    .PARAMETER TeamId
        The id of the team that will be granted access to this repository. This is only valid when creating a repository in an organization.

        Body property [ team_id ]

    .PARAMETER AutoInit
        Whether the repository is initialized with a minimal README.

        Body property [ auto_init ]

    .PARAMETER GitignoreTemplate
        The desired language or platform to apply to the .gitignore.

        Body property [ gitignore_template ]

    .PARAMETER LicenseTemplate
        The license keyword of the open source license for this repository.

        Body property [ license_template ]

    .PARAMETER AllowSquashMerge
        Whether to allow squash merges for pull requests.

        Body property [ allow_squash_merge ]

    .PARAMETER AllowMergeCommit
        Whether to allow merge commits for pull requests.

        Body property [ allow_merge_commit ]

    .PARAMETER AllowRebaseMerge
        Whether to allow rebase merges for pull requests.

        Body property [ allow_rebase_merge ]

    .PARAMETER AllowAutoMerge
        Whether to allow Auto-merge to be used on pull requests.

        Body property [ allow_auto_merge ]

    .PARAMETER DeleteBranchOnMerge
        Whether to delete head branches when pull requests are merged

        Body property [ delete_branch_on_merge ]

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

    .PARAMETER HasDownloads
        Whether downloads are enabled.

        Body property [ has_downloads ]

    .PARAMETER IsTemplate
        Whether this repository acts as a template that can be used to generate new repositories.

        Body property [ is_template ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryForAuthenticatedUser -Name 'Hello-World' -Body @{ key = 'value' }

        Invokes POST /user/repos

    .EXAMPLE
        New-GitHubRepositoryForAuthenticatedUser -Body @{ name = 'Hello-World' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-for-authenticated-user
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Description,

        [string]$Homepage,

        [switch]$Private,

        [switch]$HasIssues,

        [switch]$HasProjects,

        [switch]$HasWiki,

        [switch]$HasDiscussions,

        [long]$TeamId,

        [switch]$AutoInit,

        [string]$GitignoreTemplate,

        [string]$LicenseTemplate,

        [switch]$AllowSquashMerge,

        [switch]$AllowMergeCommit,

        [switch]$AllowRebaseMerge,

        [switch]$AllowAutoMerge,

        [switch]$DeleteBranchOnMerge,

        [ValidateSet('PR_TITLE', 'COMMIT_OR_PR_TITLE')]
        [string]$SquashMergeCommitTitle,

        [ValidateSet('PR_BODY', 'COMMIT_MESSAGES', 'BLANK')]
        [string]$SquashMergeCommitMessage,

        [ValidateSet('PR_TITLE', 'MERGE_MESSAGE')]
        [string]$MergeCommitTitle,

        [ValidateSet('PR_BODY', 'PR_TITLE', 'BLANK')]
        [string]$MergeCommitMessage,

        [switch]$HasDownloads,

        [switch]$IsTemplate,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Name = 'name'; Description = 'description'; Homepage = 'homepage'; Private = 'private'; HasIssues = 'has_issues'; HasProjects = 'has_projects'; HasWiki = 'has_wiki'; HasDiscussions = 'has_discussions'; TeamId = 'team_id'; AutoInit = 'auto_init'; GitignoreTemplate = 'gitignore_template'; LicenseTemplate = 'license_template'; AllowSquashMerge = 'allow_squash_merge'; AllowMergeCommit = 'allow_merge_commit'; AllowRebaseMerge = 'allow_rebase_merge'; AllowAutoMerge = 'allow_auto_merge'; DeleteBranchOnMerge = 'delete_branch_on_merge'; SquashMergeCommitTitle = 'squash_merge_commit_title'; SquashMergeCommitMessage = 'squash_merge_commit_message'; MergeCommitTitle = 'merge_commit_title'; MergeCommitMessage = 'merge_commit_message'; HasDownloads = 'has_downloads'; IsTemplate = 'is_template' }

        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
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
            Path        = '/user/repos'
            OperationId = 'repos/create-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a repository for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
