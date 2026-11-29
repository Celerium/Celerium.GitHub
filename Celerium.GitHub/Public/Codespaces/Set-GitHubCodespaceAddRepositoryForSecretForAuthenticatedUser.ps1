function Set-GitHubCodespaceAddRepositoryForSecretForAuthenticatedUser {
<#
    .SYNOPSIS
        Add a selected repository to a user secret

    .DESCRIPTION
        The Set-GitHubCodespaceAddRepositoryForSecretForAuthenticatedUser cmdlet invokes the PUT method of the /user/codespaces/secrets/{secret_name}/repositories/{repository_id} endpoint (Add a selected repository to a user secret)

        Adds a repository to the selected repositories for a user's development environment secret.

        The authenticated user must have Codespaces access to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' or 'codespace:secrets' scope to use this endpoint.

        Endpoint: PUT /user/codespaces/secrets/{secret_name}/repositories/{repository_id}
        API version: 2026-03-10

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER RepositoryId
        The repository_id value of the request

        Path parameter [ repository_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodespaceAddRepositoryForSecretForAuthenticatedUser -SecretName '<secret_name>' -RepositoryId 1

        Invokes PUT /user/codespaces/secrets/{secret_name}/repositories/{repository_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/add-repository-for-secret-for-authenticated-user
        Category: codespaces / secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#add-a-selected-repository-to-a-user-secret
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceAddRepositoryForSecretForAuthenticatedUser.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodespaceAddRepositoryForSecretForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RepositoryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ SecretName = 'secret_name'; RepositoryId = 'repository_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/user/codespaces/secrets/{secret_name}/repositories/{repository_id}'
            OperationId = 'codespaces/add-repository-for-secret-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Add a selected repository to a user secret')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
