function Remove-GitHubCodespaceSecretForAuthenticatedUser {
<#
    .SYNOPSIS
        Delete a secret for the authenticated user

    .DESCRIPTION
        The Remove-GitHubCodespaceSecretForAuthenticatedUser cmdlet invokes the DELETE method of the /user/codespaces/secrets/{secret_name} endpoint (Delete a secret for the authenticated user)

        Deletes a development environment secret from a user's codespaces using the secret name. Deleting the secret will remove access from all codespaces that were allowed to access the secret.

        The authenticated user must have Codespaces access to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' or 'codespace:secrets' scope to use this endpoint.

        Endpoint: DELETE /user/codespaces/secrets/{secret_name}
        API version: 2026-03-10

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCodespaceSecretForAuthenticatedUser -SecretName '<secret_name>'

        Invokes DELETE /user/codespaces/secrets/{secret_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/delete-secret-for-authenticated-user
        Category: codespaces / secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#delete-a-secret-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Remove-GitHubCodespaceSecretForAuthenticatedUser.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCodespaceSecretForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [string]$Accept
    )

    process {

        $PathMap = @{ SecretName = 'secret_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/codespaces/secrets/{secret_name}'
            OperationId = 'codespaces/delete-secret-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a secret for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
