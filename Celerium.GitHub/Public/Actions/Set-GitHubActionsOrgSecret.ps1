function Set-GitHubActionsOrgSecret {
<#
    .SYNOPSIS
        Create or update an organization secret

    .DESCRIPTION
        The Set-GitHubActionsOrgSecret cmdlet invokes the PUT method of the /orgs/{org}/actions/secrets/{secret_name} endpoint (Create or update an organization secret)

        Creates or updates an organization secret with an encrypted value. Encrypt your secret using
        LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages). For more information, see "Encrypting secrets for the REST API (https://docs.github.com/rest/guides/encrypting-secrets-for-the-rest-api)."

        Authenticated users must have collaborator access to a repository to create, update, or read secrets.

        OAuth tokens and personal access tokens (classic) need the'admin:org' scope to use this endpoint. If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/actions/secrets/{secret_name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER EncryptedValue
        Value for your secret, encrypted with LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages) using the public key retrieved from the Get an organization public key (https://docs.github.com/rest/actions/secrets#get-an-organization-public-key) endpoint.

        Required unless -Body is used

        Body property [ encrypted_value ]

    .PARAMETER KeyId
        ID of the key you used to encrypt the secret.

        Required unless -Body is used

        Body property [ key_id ]

    .PARAMETER Visibility
        Which type of organization repositories have access to the organization secret. 'selected' means only the repositories specified by 'selected_repository_ids' can access the secret.

        Required unless -Body is used

        Allowed values:
        'all', 'private', 'selected'

    .PARAMETER SelectedRepositoryIds
        An array of repository ids that can access the organization secret. You can only provide a list of repository ids when the 'visibility' is set to 'selected'. You can manage the list of selected repositories using the List selected repositories for an organization secret (https://docs.github.com/rest/actions/secrets#list-selected-repositories-for-an-organization-secret), Set selected repositories for an organization secret (https://docs.github.com/rest/actions/secrets#set-selected-repositories-for-an-organization-secret), and Remove selected repository from an organization secret (https://docs.github.com/rest/actions/secrets#remove-selected-repository-from-an-organization-secret) endpoints.

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsOrgSecret -Org 'github' -SecretName '<secret_name>' -EncryptedValue 'c2VjcmV0' -KeyId '012345678912345678' -Visibility 'all' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/actions/secrets/{secret_name}

    .EXAMPLE
        Set-GitHubActionsOrgSecret -Org 'github' -SecretName '<secret_name>' -Body @{ encrypted_value = 'c2VjcmV0' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/create-or-update-org-secret
        Category: actions / secrets

    .LINK
        https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsOrgSecret.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsOrgSecret')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$EncryptedValue,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$KeyId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('all', 'private', 'selected')]
        [string]$Visibility,

        [long[]]$SelectedRepositoryIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SecretName = 'secret_name' }
        $BodyMap = @{ EncryptedValue = 'encrypted_value'; KeyId = 'key_id'; Visibility = 'visibility'; SelectedRepositoryIds = 'selected_repository_ids' }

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
            Path        = '/orgs/{org}/actions/secrets/{secret_name}'
            OperationId = 'actions/create-or-update-org-secret'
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
