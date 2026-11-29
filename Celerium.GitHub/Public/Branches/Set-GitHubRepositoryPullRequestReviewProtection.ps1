function Set-GitHubRepositoryPullRequestReviewProtection {
<#
    .SYNOPSIS
        Update pull request review protection

    .DESCRIPTION
        The Set-GitHubRepositoryPullRequestReviewProtection cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews endpoint (Update pull request review protection)

        Protected branches are available in public repositories with GitHub Free and GitHub Free for organizations, and in public and private repositories with GitHub Pro, GitHub Team, GitHub Enterprise Cloud, and GitHub Enterprise Server. For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

        Updating pull request review enforcement requires admin or owner permissions to the repository and branch protection to be enabled.
        [!NOTE]
        Passing new arrays of 'users' and 'teams' replaces their previous values.

        Endpoint: PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews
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

    .PARAMETER DismissalRestrictions
        Specify which users, teams, and apps can dismiss pull request reviews. Pass an empty 'dismissal_restrictions' object to disable. User and team 'dismissal_restrictions' are only available for organization-owned repositories. Omit this parameter for personal repositories.

        Body property [ dismissal_restrictions ]

    .PARAMETER DismissStaleReviews
        Set to 'true' if you want to automatically dismiss approving reviews when someone pushes a new commit.

        Body property [ dismiss_stale_reviews ]

    .PARAMETER RequireCodeOwnerReviews
        Blocks merging pull requests until code owners (https://docs.github.com/articles/about-code-owners/) have reviewed.

        Body property [ require_code_owner_reviews ]

    .PARAMETER RequiredApprovingReviewCount
        Specifies the number of reviewers required to approve pull requests. Use a number between 1 and 6 or 0 to not require reviewers.

        Body property [ required_approving_review_count ]

    .PARAMETER RequireLastPushApproval
        Whether the most recent push must be approved by someone other than the person who pushed it. Default: 'false'

        Body property [ require_last_push_approval ]

    .PARAMETER BypassPullRequestAllowances
        Allow specific users, teams, or apps to bypass pull request requirements.

        Body property [ bypass_pull_request_allowances ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryPullRequestReviewProtection -Owner 'octocat' -Repo 'Hello-World' -Branch '<branch>'

        Invokes PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews

    .EXAMPLE
        Set-GitHubRepositoryPullRequestReviewProtection -Owner 'octocat' -Repo 'Hello-World' -Branch '<branch>' -Body @{ dismissal_restrictions = @{ key = 'value' } }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update-pull-request-review-protection
        Category: branches / branch-protection

    .LINK
        https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-pull-request-review-protection
        https://celerium.github.io/Celerium.GitHub/site/Branches/Set-GitHubRepositoryPullRequestReviewProtection.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'BypassPullRequestAllowances')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryPullRequestReviewProtection')]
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

        [object]$DismissalRestrictions,

        [switch]$DismissStaleReviews,

        [switch]$RequireCodeOwnerReviews,

        [long]$RequiredApprovingReviewCount,

        [switch]$RequireLastPushApproval,

        [object]$BypassPullRequestAllowances,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Branch = 'branch' }
        $BodyMap = @{ DismissalRestrictions = 'dismissal_restrictions'; DismissStaleReviews = 'dismiss_stale_reviews'; RequireCodeOwnerReviews = 'require_code_owner_reviews'; RequiredApprovingReviewCount = 'required_approving_review_count'; RequireLastPushApproval = 'require_last_push_approval'; BypassPullRequestAllowances = 'bypass_pull_request_allowances' }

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
            Path        = '/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews'
            OperationId = 'repos/update-pull-request-review-protection'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update pull request review protection')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
