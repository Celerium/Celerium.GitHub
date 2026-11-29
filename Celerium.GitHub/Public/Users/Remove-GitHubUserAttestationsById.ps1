function Remove-GitHubUserAttestationsById {
<#
    .SYNOPSIS
        Delete attestations by ID

    .DESCRIPTION
        The Remove-GitHubUserAttestationsById cmdlet invokes the DELETE method of the /users/{username}/attestations/{attestation_id} endpoint (Delete attestations by ID)

        Delete an artifact attestation by unique ID that is associated with a repository owned by a user.

        Endpoint: DELETE /users/{username}/attestations/{attestation_id}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER AttestationId
        Attestation ID

        Path parameter [ attestation_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserAttestationsById -Username 'octocat' -AttestationId 1

        Invokes DELETE /users/{username}/attestations/{attestation_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-attestations-by-id
        Category: users / attestations

    .LINK
        https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-id
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserAttestationsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserAttestationsById')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$AttestationId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; AttestationId = 'attestation_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/users/{username}/attestations/{attestation_id}'
            OperationId = 'users/delete-attestations-by-id'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete attestations by ID')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
