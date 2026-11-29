function Get-GitHubRepositoryCommitSignatureProtection {
<#
    .SYNOPSIS
        Get commit signature protection

    .DESCRIPTION
        The Get-GitHubRepositoryCommitSignatureProtection cmdlet invokes the GET method of the /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures endpoint (Get commit signature protection)

        Protected branches are available in public repositories with GitHub Free and GitHub Free for organizations, and in public and private repositories with GitHub Pro, GitHub Team, GitHub Enterprise Cloud, and GitHub Enterprise Server. For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

        When authenticated with admin or owner permissions to the repository, you can use this endpoint to check whether a branch requires signed commits. An enabled status of 'true' indicates you must sign commits on this branch. For more information, see Signing commits with GPG (https://docs.github.com/articles/signing-commits-with-gpg) in GitHub Help.
        [!NOTE]
        You must enable branch protection to require signed commits.

        Endpoint: GET /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryCommitSignatureProtection -Owner 'octocat' -Repo 'Hello-World' -Branch '<branch>'

        Invokes GET /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-commit-signature-protection
        Category: branches / branch-protection

    .LINK
        https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-commit-signature-protection
        https://celerium.github.io/Celerium.GitHub/site/Branches/Get-GitHubRepositoryCommitSignatureProtection.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCommitSignatureProtection')]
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

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Branch = 'branch' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures'
            OperationId = 'repos/get-commit-signature-protection'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
