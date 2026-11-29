function Remove-GitHubAgentOrgSecret {
<#
    .SYNOPSIS
        Delete an organization secret

    .DESCRIPTION
        The Remove-GitHubAgentOrgSecret cmdlet invokes the DELETE method of the /orgs/{org}/agents/secrets/{secret_name} endpoint (Delete an organization secret)

        Deletes a secret in an organization using the secret name.

        Authenticated users must have collaborator access to a repository to create, update, or read secrets.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint. If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/agents/secrets/{secret_name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubAgentOrgSecret -Org 'github' -SecretName '<secret_name>'

        Invokes DELETE /orgs/{org}/agents/secrets/{secret_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agents/delete-org-secret
        Category: agents / secrets

    .LINK
        https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#delete-an-organization-secret
        https://celerium.github.io/Celerium.GitHub/site/Agents/Remove-GitHubAgentOrgSecret.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveAgentOrgSecret')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SecretName = 'secret_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/agents/secrets/{secret_name}'
            OperationId = 'agents/delete-org-secret'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an organization secret')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
