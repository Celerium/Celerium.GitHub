function Remove-GitHubCodespaceRepoSecret {
<#
    .SYNOPSIS
        Delete a repository secret

    .DESCRIPTION
        The Remove-GitHubCodespaceRepoSecret cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/codespaces/secrets/{secret_name} endpoint (Delete a repository secret)

        Deletes a development environment secret in a repository using the secret name.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint. The associated user must be a repository admin.

        Endpoint: DELETE /repos/{owner}/{repo}/codespaces/secrets/{secret_name}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCodespaceRepoSecret -Owner 'octocat' -Repo 'Hello-World' -SecretName '<secret_name>'

        Invokes DELETE /repos/{owner}/{repo}/codespaces/secrets/{secret_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/delete-repo-secret
        Category: codespaces / repository-secrets

    .LINK
        https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#delete-a-repository-secret
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Remove-GitHubCodespaceRepoSecret.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCodespaceRepoSecret')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; SecretName = 'secret_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/codespaces/secrets/{secret_name}'
            OperationId = 'codespaces/delete-repo-secret'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a repository secret')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
