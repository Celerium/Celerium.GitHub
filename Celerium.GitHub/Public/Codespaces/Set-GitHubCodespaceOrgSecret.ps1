function Set-GitHubCodespaceOrgSecret {
<#
    .SYNOPSIS
        Create or update an organization secret

    .DESCRIPTION
        The Set-GitHubCodespaceOrgSecret cmdlet invokes the PUT method of the /orgs/{org}/codespaces/secrets/{secret_name} endpoint (Create or update an organization secret)

        Creates or updates an organization development environment secret with an encrypted value. Encrypt your secret using
        LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages). For more information, see "Encrypting secrets for the REST API (https://docs.github.com/rest/guides/encrypting-secrets-for-the-rest-api)."

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/codespaces/secrets/{secret_name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER Visibility
        Which type of organization repositories have access to the organization secret. 'selected' means only the repositories specified by 'selected_repository_ids' can access the secret.

        Required unless -Body is used

        Allowed values:
        'all', 'private', 'selected'

    .PARAMETER EncryptedValue
        The value for your secret, encrypted with LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages) using the public key retrieved from the Get an organization public key (https://docs.github.com/rest/codespaces/organization-secrets#get-an-organization-public-key) endpoint.

        Body property [ encrypted_value ]

    .PARAMETER KeyId
        The ID of the key you used to encrypt the secret.

        Body property [ key_id ]

    .PARAMETER SelectedRepositoryIds
        An array of repository IDs that can access the organization secret. You can only provide a list of repository IDs when the 'visibility' is set to 'selected'. You can manage the list of selected repositories using the List selected repositories for an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#list-selected-repositories-for-an-organization-secret), Set selected repositories for an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#set-selected-repositories-for-an-organization-secret), and Remove selected repository from an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#remove-selected-repository-from-an-organization-secret) endpoints.

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodespaceOrgSecret -Org 'github' -SecretName '<secret_name>' -Visibility 'all' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/codespaces/secrets/{secret_name}

    .EXAMPLE
        Set-GitHubCodespaceOrgSecret -Org 'github' -SecretName '<secret_name>' -Body @{ visibility = 'all' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/create-or-update-org-secret
        Category: codespaces / organization-secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceOrgSecret.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodespaceOrgSecret')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('all', 'private', 'selected')]
        [string]$Visibility,

        [string]$EncryptedValue,

        [string]$KeyId,

        [long[]]$SelectedRepositoryIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SecretName = 'secret_name' }
        $BodyMap = @{ Visibility = 'visibility'; EncryptedValue = 'encrypted_value'; KeyId = 'key_id'; SelectedRepositoryIds = 'selected_repository_ids' }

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
            Path        = '/orgs/{org}/codespaces/secrets/{secret_name}'
            OperationId = 'codespaces/create-or-update-org-secret'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Create or update an organization secret')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
