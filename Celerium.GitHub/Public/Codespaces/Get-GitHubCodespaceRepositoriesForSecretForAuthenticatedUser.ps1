function Get-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser {
<#
    .SYNOPSIS
        List selected repositories for a user secret

    .DESCRIPTION
        The Get-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser cmdlet invokes the GET method of the /user/codespaces/secrets/{secret_name}/repositories endpoint (List selected repositories for a user secret)

        List the repositories that have been granted the ability to use a user's development environment secret.

        The authenticated user must have Codespaces access to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' or 'codespace:secrets' scope to use this endpoint.

        Endpoint: GET /user/codespaces/secrets/{secret_name}/repositories
        API version: 2026-03-10

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser -SecretName '<secret_name>'

        Invokes GET /user/codespaces/secrets/{secret_name}/repositories

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/list-repositories-for-secret-for-authenticated-user
        Category: codespaces / secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#list-selected-repositories-for-a-user-secret
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespaceRepositoriesForSecretForAuthenticatedUser')]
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
            Method      = 'GET'
            Path        = '/user/codespaces/secrets/{secret_name}/repositories'
            OperationId = 'codespaces/list-repositories-for-secret-for-authenticated-user'
            PathParameters = $PathValues
            PaginationProperty = 'repositories'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
