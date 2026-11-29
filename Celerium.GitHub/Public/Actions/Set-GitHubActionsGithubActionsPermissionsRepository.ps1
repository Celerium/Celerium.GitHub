function Set-GitHubActionsGithubActionsPermissionsRepository {
<#
    .SYNOPSIS
        Set GitHub Actions permissions for a repository

    .DESCRIPTION
        The Set-GitHubActionsGithubActionsPermissionsRepository cmdlet invokes the PUT method of the /repos/{owner}/{repo}/actions/permissions endpoint (Set GitHub Actions permissions for a repository)

        Sets the GitHub Actions permissions policy for enabling GitHub Actions and allowed actions and reusable workflows in the repository.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: PUT /repos/{owner}/{repo}/actions/permissions
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Enabled
        Whether GitHub Actions is enabled on the repository.

        Required unless -Body is used

    .PARAMETER AllowedActions
        The permissions policy that controls the actions and reusable workflows that are allowed to run.

        Body property [ allowed_actions ]

        Allowed values:
        'all', 'local_only', 'selected'

    .PARAMETER ShaPinningRequired
        Whether actions must be pinned to a full-length commit SHA.

        Body property [ sha_pinning_required ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsGithubActionsPermissionsRepository -Owner 'octocat' -Repo 'Hello-World' -Enabled -Body @{ key = 'value' }

        Invokes PUT /repos/{owner}/{repo}/actions/permissions

    .EXAMPLE
        Set-GitHubActionsGithubActionsPermissionsRepository -Owner 'octocat' -Repo 'Hello-World' -Body @{ enabled = $true }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-github-actions-permissions-repository
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-github-actions-permissions-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsGithubActionsPermissionsRepository.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsGithubActionsPermissionsRepository')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$Enabled,

        [ValidateSet('all', 'local_only', 'selected')]
        [string]$AllowedActions,

        [switch]$ShaPinningRequired,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Enabled = 'enabled'; AllowedActions = 'allowed_actions'; ShaPinningRequired = 'sha_pinning_required' }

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
            Path        = '/repos/{owner}/{repo}/actions/permissions'
            OperationId = 'actions/set-github-actions-permissions-repository'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set GitHub Actions permissions for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
