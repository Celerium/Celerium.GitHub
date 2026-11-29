function Set-GitHubCodespaceSecretForAuthenticatedUser {
<#
    .SYNOPSIS
        Create or update a secret for the authenticated user

    .DESCRIPTION
        The Set-GitHubCodespaceSecretForAuthenticatedUser cmdlet invokes the PUT method of the /user/codespaces/secrets/{secret_name} endpoint (Create or update a secret for the authenticated user)

        Creates or updates a development environment secret for a user's codespace with an encrypted value. Encrypt your secret using
        LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages). For more information, see "Encrypting secrets for the REST API (https://docs.github.com/rest/guides/encrypting-secrets-for-the-rest-api)."

        The authenticated user must have Codespaces access to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' or 'codespace:secrets' scope to use this endpoint.

        Endpoint: PUT /user/codespaces/secrets/{secret_name}
        API version: 2026-03-10

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER KeyId
        ID of the key you used to encrypt the secret.

        Required unless -Body is used

        Body property [ key_id ]

    .PARAMETER EncryptedValue
        Value for your secret, encrypted with LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages) using the public key retrieved from the Get the public key for the authenticated user (https://docs.github.com/rest/codespaces/secrets#get-public-key-for-the-authenticated-user) endpoint.

        Body property [ encrypted_value ]

    .PARAMETER SelectedRepositoryIds
        An array of repository ids that can access the user secret. You can manage the list of selected repositories using the List selected repositories for a user secret (https://docs.github.com/rest/codespaces/secrets#list-selected-repositories-for-a-user-secret), Set selected repositories for a user secret (https://docs.github.com/rest/codespaces/secrets#set-selected-repositories-for-a-user-secret), and Remove a selected repository from a user secret (https://docs.github.com/rest/codespaces/secrets#remove-a-selected-repository-from-a-user-secret) endpoints.

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodespaceSecretForAuthenticatedUser -SecretName '<secret_name>' -KeyId '012345678912345678' -Body @{ key = 'value' }

        Invokes PUT /user/codespaces/secrets/{secret_name}

    .EXAMPLE
        Set-GitHubCodespaceSecretForAuthenticatedUser -SecretName '<secret_name>' -Body @{ key_id = '012345678912345678' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/create-or-update-secret-for-authenticated-user
        Category: codespaces / secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#create-or-update-a-secret-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceSecretForAuthenticatedUser.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodespaceSecretForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$KeyId,

        [string]$EncryptedValue,

        [object[]]$SelectedRepositoryIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ SecretName = 'secret_name' }
        $BodyMap = @{ KeyId = 'key_id'; EncryptedValue = 'encrypted_value'; SelectedRepositoryIds = 'selected_repository_ids' }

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
            Path        = '/user/codespaces/secrets/{secret_name}'
            OperationId = 'codespaces/create-or-update-secret-for-authenticated-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Create or update a secret for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
