function Remove-GitHubRepositoryDeployKey {
<#
    .SYNOPSIS
        Delete a deploy key

    .DESCRIPTION
        The Remove-GitHubRepositoryDeployKey cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/keys/{key_id} endpoint (Delete a deploy key)

        Deploy keys are immutable. If you need to update a key, remove the key and create a new one instead.

        Endpoint: DELETE /repos/{owner}/{repo}/keys/{key_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER KeyId
        The unique identifier of the key.

        Path parameter [ key_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubRepositoryDeployKey -Owner 'octocat' -Repo 'Hello-World' -KeyId 1

        Invokes DELETE /repos/{owner}/{repo}/keys/{key_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/delete-deploy-key
        Category: deploy-keys / deploy-keys

    .LINK
        https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#delete-a-deploy-key
        https://celerium.github.io/Celerium.GitHub/site/DeployKeys/Remove-GitHubRepositoryDeployKey.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveRepositoryDeployKey')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$KeyId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; KeyId = 'key_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/keys/{key_id}'
            OperationId = 'repos/delete-deploy-key'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a deploy key')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
