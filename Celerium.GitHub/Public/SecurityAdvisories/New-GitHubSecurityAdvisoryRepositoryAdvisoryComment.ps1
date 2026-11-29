function New-GitHubSecurityAdvisoryRepositoryAdvisoryComment {
<#
    .SYNOPSIS
        Create a repository advisory comment

    .DESCRIPTION
        The New-GitHubSecurityAdvisoryRepositoryAdvisoryComment cmdlet invokes the POST method of the /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments endpoint (Create a repository advisory comment)

        Creates a comment on a repository security advisory.

        In order to create a comment, the authenticated user must be an advisory collaborator, security manager, or repository administrator.

        Endpoint: POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments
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
        New-GitHubSecurityAdvisoryRepositoryAdvisoryComment -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>' -BodyText 'Thanks for the report. We are working on a fix.' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments

    .EXAMPLE
        New-GitHubSecurityAdvisoryRepositoryAdvisoryComment -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>' -Body @{ body = 'Thanks for the report. We are working on a fix.' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/create-repository-advisory-comment
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-repository-advisory-comment
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryRepositoryAdvisoryComment.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewSecurityAdvisoryRepositoryAdvisoryComment')]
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

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$BodyText,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; GhsaId = 'ghsa_id' }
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
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments'
            OperationId = 'security-advisories/create-repository-advisory-comment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a repository advisory comment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
