function Set-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization {
<#
    .SYNOPSIS
        Set default workflow permissions for an organization

    .DESCRIPTION
        The Set-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization cmdlet invokes the PUT method of the /orgs/{org}/actions/permissions/workflow endpoint (Set default workflow permissions for an organization)

        Sets the default workflow permissions granted to the 'GITHUB_TOKEN' when running workflows in an organization, and sets if GitHub Actions
        can submit approving pull request reviews. For more information, see
        "Setting the permissions of the GITHUB_TOKEN for your organization (https://docs.github.com/organizations/managing-organization-settings/disabling-or-limiting-github-actions-for-your-organization#setting-the-permissions-of-the-github_token-for-your-organization)."

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/actions/permissions/workflow
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER DefaultWorkflowPermissions
        The default workflow permissions granted to the GITHUB_TOKEN when running workflows.

        Body property [ default_workflow_permissions ]

        Allowed values:
        'read', 'write'

    .PARAMETER CanApprovePullRequestReviews
        Whether GitHub Actions can approve pull requests. Enabling this can be a security risk.

        Body property [ can_approve_pull_request_reviews ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization -Org 'github'

        Invokes PUT /orgs/{org}/actions/permissions/workflow

    .EXAMPLE
        Set-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization -Org 'github' -Body @{ default_workflow_permissions = 'read' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-github-actions-default-workflow-permissions-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-default-workflow-permissions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsGithubActionsDefaultWorkflowPermissionsOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [ValidateSet('read', 'write')]
        [string]$DefaultWorkflowPermissions,

        [switch]$CanApprovePullRequestReviews,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ DefaultWorkflowPermissions = 'default_workflow_permissions'; CanApprovePullRequestReviews = 'can_approve_pull_request_reviews' }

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
            Path        = '/orgs/{org}/actions/permissions/workflow'
            OperationId = 'actions/set-github-actions-default-workflow-permissions-organization'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set default workflow permissions for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
