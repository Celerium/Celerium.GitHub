function New-GitHubActionsRegistrationTokenForRepo {
<#
    .SYNOPSIS
        Create a registration token for a repository

    .DESCRIPTION
        The New-GitHubActionsRegistrationTokenForRepo cmdlet invokes the POST method of the /repos/{owner}/{repo}/actions/runners/registration-token endpoint (Create a registration token for a repository)

        Returns a token that you can pass to the 'config' script. The token expires after one hour.

        For example, you can replace 'TOKEN' in the following example with the registration token provided by this endpoint to configure your self-hosted runner:

        ./config.sh --url https://github.com/octo-org --token TOKEN

        Authenticated users must have admin access to the repository to use this endpoint.

        OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/actions/runners/registration-token
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubActionsRegistrationTokenForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes POST /repos/{owner}/{repo}/actions/runners/registration-token

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/create-registration-token-for-repo
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-registration-token-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsRegistrationTokenForRepo.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewActionsRegistrationTokenForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/actions/runners/registration-token'
            OperationId = 'actions/create-registration-token-for-repo'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a registration token for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
