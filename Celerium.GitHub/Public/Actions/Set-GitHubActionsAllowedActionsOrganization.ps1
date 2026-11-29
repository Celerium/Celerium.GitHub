function Set-GitHubActionsAllowedActionsOrganization {
<#
    .SYNOPSIS
        Set allowed actions and reusable workflows for an organization

    .DESCRIPTION
        The Set-GitHubActionsAllowedActionsOrganization cmdlet invokes the PUT method of the /orgs/{org}/actions/permissions/selected-actions endpoint (Set allowed actions and reusable workflows for an organization)

        Sets the actions and reusable workflows that are allowed in an organization. To use this endpoint, the organization permission policy for 'allowed_actions' must be configured to 'selected'. For more information, see "Set GitHub Actions permissions for an organization (#set-github-actions-permissions-for-an-organization)."

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/actions/permissions/selected-actions
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        Set-GitHubActionsAllowedActionsOrganization -Org 'github'

        Invokes PUT /orgs/{org}/actions/permissions/selected-actions

    .EXAMPLE
        Set-GitHubActionsAllowedActionsOrganization -Org 'github' -Body @{ github_owned_allowed = $true }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-allowed-actions-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-allowed-actions-and-reusable-workflows-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsAllowedActionsOrganization.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsAllowedActionsOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [switch]$GithubOwnedAllowed,

        [switch]$VerifiedAllowed,

        [string[]]$PatternsAllowed,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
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
            Path        = '/orgs/{org}/actions/permissions/selected-actions'
            OperationId = 'actions/set-allowed-actions-organization'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set allowed actions and reusable workflows for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
