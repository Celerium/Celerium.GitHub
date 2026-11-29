function Set-GitHubActionsAllowedActionsRepository {
<#
    .SYNOPSIS
        Set allowed actions and reusable workflows for a repository

    .DESCRIPTION
        The Set-GitHubActionsAllowedActionsRepository cmdlet invokes the PUT method of the /repos/{owner}/{repo}/actions/permissions/selected-actions endpoint (Set allowed actions and reusable workflows for a repository)

        Sets the actions and reusable workflows that are allowed in a repository. To use this endpoint, the repository permission policy for 'allowed_actions' must be configured to 'selected'. For more information, see "Set GitHub Actions permissions for a repository (#set-github-actions-permissions-for-a-repository)."

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: PUT /repos/{owner}/{repo}/actions/permissions/selected-actions
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER GithubOwnedAllowed
        Whether GitHub-owned actions are allowed. For example, this includes the actions in the 'actions' organization.

        Body property [ github_owned_allowed ]

    .PARAMETER VerifiedAllowed
        Whether actions from GitHub Marketplace verified creators are allowed. Set to 'true' to allow all actions by GitHub Marketplace verified creators.

        Body property [ verified_allowed ]

    .PARAMETER PatternsAllowed
        Specifies a list of string-matching patterns to allow specific action(s) and reusable workflow(s). Wildcards, tags, and SHAs are allowed. For example, 'monalisa/octocat@*', 'monalisa/octocat@v2', 'monalisa/*'.
        [!NOTE]
        The 'patterns_allowed' setting only applies to public repositories.

        Body property [ patterns_allowed ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsAllowedActionsRepository -Owner 'octocat' -Repo 'Hello-World'

        Invokes PUT /repos/{owner}/{repo}/actions/permissions/selected-actions

    .EXAMPLE
        Set-GitHubActionsAllowedActionsRepository -Owner 'octocat' -Repo 'Hello-World' -Body @{ github_owned_allowed = $true }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-allowed-actions-repository
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-allowed-actions-and-reusable-workflows-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsAllowedActionsRepository.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsAllowedActionsRepository')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [switch]$GithubOwnedAllowed,

        [switch]$VerifiedAllowed,

        [string[]]$PatternsAllowed,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ GithubOwnedAllowed = 'github_owned_allowed'; VerifiedAllowed = 'verified_allowed'; PatternsAllowed = 'patterns_allowed' }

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
            Path        = '/repos/{owner}/{repo}/actions/permissions/selected-actions'
            OperationId = 'actions/set-allowed-actions-repository'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set allowed actions and reusable workflows for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
