function Set-GitHubCodespaceSelectedReposForOrgSecret {
<#
    .SYNOPSIS
        Set selected repositories for an organization secret

    .DESCRIPTION
        The Set-GitHubCodespaceSelectedReposForOrgSecret cmdlet invokes the PUT method of the /orgs/{org}/codespaces/secrets/{secret_name}/repositories endpoint (Set selected repositories for an organization secret)

        Replaces all repositories for an organization development environment secret when the 'visibility'
        for repository access is set to 'selected'. The visibility is set when you Create
        or update an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#create-or-update-an-organization-secret).

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER SelectedRepositoryIds
        An array of repository ids that can access the organization secret. You can only provide a list of repository ids when the 'visibility' is set to 'selected'. You can add and remove individual repositories using the Set selected repositories for an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#set-selected-repositories-for-an-organization-secret) and Remove selected repository from an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#remove-selected-repository-from-an-organization-secret) endpoints.

        Required unless -Body is used

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodespaceSelectedReposForOrgSecret -Org 'github' -SecretName '<secret_name>' -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories

    .EXAMPLE
        Set-GitHubCodespaceSelectedReposForOrgSecret -Org 'github' -SecretName '<secret_name>' -Body @{ selected_repository_ids = 1, 2 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/set-selected-repos-for-org-secret
        Category: codespaces / organization-secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceSelectedReposForOrgSecret.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodespaceSelectedReposForOrgSecret')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long[]]$SelectedRepositoryIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SecretName = 'secret_name' }
        $BodyMap = @{ SelectedRepositoryIds = 'selected_repository_ids' }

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
            Path        = '/orgs/{org}/codespaces/secrets/{secret_name}/repositories'
            OperationId = 'codespaces/set-selected-repos-for-org-secret'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set selected repositories for an organization secret')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
