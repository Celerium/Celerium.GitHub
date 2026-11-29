function Set-GitHubCodespaceAddSelectedRepoToOrgSecret {
<#
    .SYNOPSIS
        Add selected repository to an organization secret

    .DESCRIPTION
        The Set-GitHubCodespaceAddSelectedRepoToOrgSecret cmdlet invokes the PUT method of the /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id} endpoint (Add selected repository to an organization secret)

        Adds a repository to an organization development environment secret when the 'visibility' for repository access is set to 'selected'. The visibility is set when you Create or update an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#create-or-update-an-organization-secret).
        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        Set-GitHubCodespaceAddSelectedRepoToOrgSecret -Org 'github' -SecretName '<secret_name>' -RepositoryId 1

        Invokes PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/add-selected-repo-to-org-secret
        Category: codespaces / organization-secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceAddSelectedRepoToOrgSecret.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodespaceAddSelectedRepoToOrgSecret')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RepositoryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SecretName = 'secret_name'; RepositoryId = 'repository_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}'
            OperationId = 'codespaces/add-selected-repo-to-org-secret'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Add selected repository to an organization secret')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
