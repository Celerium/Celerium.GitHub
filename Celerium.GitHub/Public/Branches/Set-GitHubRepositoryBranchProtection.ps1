function Set-GitHubRepositoryBranchProtection {
<#
    .SYNOPSIS
        Update branch protection

    .DESCRIPTION
        The Set-GitHubRepositoryBranchProtection cmdlet invokes the PUT method of the /repos/{owner}/{repo}/branches/{branch}/protection endpoint (Update branch protection)

        Protected branches are available in public repositories with GitHub Free and GitHub Free for organizations, and in public and private repositories with GitHub Pro, GitHub Team, GitHub Enterprise Cloud, and GitHub Enterprise Server. For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

        Protecting a branch requires admin or owner permissions to the repository.
        [!NOTE]
        Passing new arrays of 'users' and 'teams' replaces their previous values.
        [!NOTE]
        The list of users, apps, and teams in total is limited to 100 items.

        Endpoint: PUT /repos/{owner}/{repo}/branches/{branch}/protection
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Branch
        The name of the branch. Cannot contain wildcard characters. To use wildcard characters in branch names, use the GraphQL API (https://docs.github.com/graphql).

        Path parameter [ branch ]

    .PARAMETER RequiredStatusChecks
        Require status checks to pass before merging. Set to 'null' to disable.

        Required unless -Body is used

        Body property [ required_status_checks ]

    .PARAMETER EnforceAdmins
        Enforce all configured restrictions for administrators. Set to 'true' to enforce required status checks for repository administrators. Set to 'null' to disable.

        Required unless -Body is used

        Body property [ enforce_admins ]

    .PARAMETER RequiredPullRequestReviews
        Require at least one approving review on a pull request, before merging. Set to 'null' to disable.

        Required unless -Body is used

        Body property [ required_pull_request_reviews ]

    .PARAMETER Restrictions
        Restrict who can push to the protected branch. User, app, and team 'restrictions' are only available for organization-owned repositories. Set to 'null' to disable.

        Required unless -Body is used

    .PARAMETER RequiredLinearHistory
        Enforces a linear commit Git history, which prevents anyone from pushing merge commits to a branch. Set to 'true' to enforce a linear commit history. Set to 'false' to disable a linear commit Git history. Your repository must allow squash merging or rebase merging before you can enable a linear commit history. Default: 'false'. For more information, see "Requiring a linear commit history (https://docs.github.com/github/administering-a-repository/requiring-a-linear-commit-history)" in the GitHub Help documentation.

        Body property [ required_linear_history ]

    .PARAMETER AllowForcePushes
        Permits force pushes to the protected branch by anyone with write access to the repository. Set to 'true' to allow force pushes. Set to 'false' or 'null' to block force pushes. Default: 'false'. For more information, see "Enabling force pushes to a protected branch (https://docs.github.com/github/administering-a-repository/enabling-force-pushes-to-a-protected-branch)" in the GitHub Help documentation."

        Body property [ allow_force_pushes ]

    .PARAMETER AllowDeletions
        Allows deletion of the protected branch by anyone with write access to the repository. Set to 'false' to prevent deletion of the protected branch. Default: 'false'. For more information, see "Enabling force pushes to a protected branch (https://docs.github.com/github/administering-a-repository/enabling-force-pushes-to-a-protected-branch)" in the GitHub Help documentation.

        Body property [ allow_deletions ]

    .PARAMETER BlockCreations
        If set to 'true', the 'restrictions' branch protection settings which limits who can push will also block pushes which create new branches, unless the push is initiated by a user, team, or app which has the ability to push. Set to 'true' to restrict new branch creation. Default: 'false'.

        Body property [ block_creations ]

    .PARAMETER RequiredConversationResolution
        Requires all conversations on code to be resolved before a pull request can be merged into a branch that matches this rule. Set to 'false' to disable. Default: 'false'.

        Body property [ required_conversation_resolution ]

    .PARAMETER LockBranch
        Whether to set the branch as read-only. If this is true, users will not be able to push to the branch. Default: 'false'.

        Body property [ lock_branch ]

    .PARAMETER AllowForkSyncing
        Whether users can pull changes from upstream when the branch is locked. Set to 'true' to allow fork syncing. Set to 'false' to prevent fork syncing. Default: 'false'.

        Body property [ allow_fork_syncing ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryBranchProtection -Owner 'octocat' -Repo 'Hello-World' -Branch '<branch>' -RequiredStatusChecks @{ key = 'value' } -EnforceAdmins -RequiredPullRequestReviews @{ key = 'value' } -Restrictions @{ key = 'value' } -Body @{ key = 'value' }

        Invokes PUT /repos/{owner}/{repo}/branches/{branch}/protection

    .EXAMPLE
        Set-GitHubRepositoryBranchProtection -Owner 'octocat' -Repo 'Hello-World' -Branch '<branch>' -Body @{ required_status_checks = @{ key = 'value' } }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update-branch-protection
        Category: branches / branch-protection

    .LINK
        https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-branch-protection
        https://celerium.github.io/Celerium.GitHub/site/Branches/Set-GitHubRepositoryBranchProtection.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryBranchProtection')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Branch,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object]$RequiredStatusChecks,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$EnforceAdmins,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object]$RequiredPullRequestReviews,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object]$Restrictions,

        [switch]$RequiredLinearHistory,

        [switch]$AllowForcePushes,

        [switch]$AllowDeletions,

        [switch]$BlockCreations,

        [switch]$RequiredConversationResolution,

        [switch]$LockBranch,

        [switch]$AllowForkSyncing,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Branch = 'branch' }
        $BodyMap = @{ RequiredStatusChecks = 'required_status_checks'; EnforceAdmins = 'enforce_admins'; RequiredPullRequestReviews = 'required_pull_request_reviews'; Restrictions = 'restrictions'; RequiredLinearHistory = 'required_linear_history'; AllowForcePushes = 'allow_force_pushes'; AllowDeletions = 'allow_deletions'; BlockCreations = 'block_creations'; RequiredConversationResolution = 'required_conversation_resolution'; LockBranch = 'lock_branch'; AllowForkSyncing = 'allow_fork_syncing' }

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
            Method      = 'PUT'
            Path        = '/repos/{owner}/{repo}/branches/{branch}/protection'
            OperationId = 'repos/update-branch-protection'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Update branch protection')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
