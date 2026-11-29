function New-GitHubUserDeleteAttestationsBulk {
<#
    .SYNOPSIS
        Delete attestations in bulk

    .DESCRIPTION
        The New-GitHubUserDeleteAttestationsBulk cmdlet invokes the POST method of the /users/{username}/attestations/delete-request endpoint (Delete attestations in bulk)

        Delete artifact attestations in bulk by either subject digests or unique ID.

        Endpoint: POST /users/{username}/attestations/delete-request
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER SubjectDigests
        List of subject digests associated with the artifact attestations to delete.

        Body property [ subject_digests ]

    .PARAMETER AttestationIds
        List of unique IDs associated with the artifact attestations to delete.

        Body property [ attestation_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubUserDeleteAttestationsBulk -Username 'octocat'

        Invokes POST /users/{username}/attestations/delete-request

    .EXAMPLE
        New-GitHubUserDeleteAttestationsBulk -Username 'octocat' -Body @{ subject_digests = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-attestations-bulk
        Category: users / attestations

    .LINK
        https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-in-bulk
        https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserDeleteAttestationsBulk.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewUserDeleteAttestationsBulk')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string[]]$SubjectDigests,

        [long[]]$AttestationIds,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }
        $BodyMap = @{ SubjectDigests = 'subject_digests'; AttestationIds = 'attestation_ids' }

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
            Method      = 'POST'
            Path        = '/users/{username}/attestations/delete-request'
            OperationId = 'users/delete-attestations-bulk'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Delete attestations in bulk')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
