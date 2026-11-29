function Set-GitHubSecurityAdvisoryRepositoryAdvisoryComment {
<#
    .SYNOPSIS
        Update a repository advisory comment

    .DESCRIPTION
        The Set-GitHubSecurityAdvisoryRepositoryAdvisoryComment cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id} endpoint (Update a repository advisory comment)

        Update the body of a comment on a repository security advisory using the comment's ID.

        In order to update a comment, the authenticated user must be the author of the comment, or a security manager or administrator of the repository.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:write' scope to use this endpoint.

        Endpoint: PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER GhsaId
        The GHSA (GitHub Security Advisory) identifier of the advisory.

        Path parameter [ ghsa_id ]

    .PARAMETER CommentId
        The unique identifier of the comment.

        Path parameter [ comment_id ]

    .PARAMETER BodyText
        The contents of the comment.

        Required unless -Body is used

        Body property [ body ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubSecurityAdvisoryRepositoryAdvisoryComment -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>' -CommentId 1 -BodyText 'Updated comment body.' -Body @{ key = 'value' }

        Invokes PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}

    .EXAMPLE
        Set-GitHubSecurityAdvisoryRepositoryAdvisoryComment -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>' -CommentId 1 -Body @{ body = 'Updated comment body.' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/update-repository-advisory-comment
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#update-a-repository-advisory-comment
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Set-GitHubSecurityAdvisoryRepositoryAdvisoryComment.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetSecurityAdvisoryRepositoryAdvisoryComment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GhsaId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$CommentId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$BodyText,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; GhsaId = 'ghsa_id'; CommentId = 'comment_id' }
        $BodyMap = @{ BodyText = 'body' }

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
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}'
            OperationId = 'security-advisories/update-repository-advisory-comment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a repository advisory comment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
