function Remove-GitHubUserAttestationsBySubjectDigest {
<#
    .SYNOPSIS
        Delete attestations by subject digest

    .DESCRIPTION
        The Remove-GitHubUserAttestationsBySubjectDigest cmdlet invokes the DELETE method of the /users/{username}/attestations/digest/{subject_digest} endpoint (Delete attestations by subject digest)

        Delete an artifact attestation by subject digest.

        Endpoint: DELETE /users/{username}/attestations/digest/{subject_digest}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER SubjectDigest
        Subject Digest

        Path parameter [ subject_digest ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserAttestationsBySubjectDigest -Username 'octocat' -SubjectDigest '<subject_digest>'

        Invokes DELETE /users/{username}/attestations/digest/{subject_digest}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-attestations-by-subject-digest
        Category: users / attestations

    .LINK
        https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-subject-digest
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserAttestationsBySubjectDigest.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserAttestationsBySubjectDigest')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SubjectDigest,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; SubjectDigest = 'subject_digest' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/users/{username}/attestations/digest/{subject_digest}'
            OperationId = 'users/delete-attestations-by-subject-digest'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete attestations by subject digest')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
