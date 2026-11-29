function Set-GitHubSecurityAdvisoryRepositoryAdvisory {
<#
    .SYNOPSIS
        Update a repository security advisory

    .DESCRIPTION
        The Set-GitHubSecurityAdvisoryRepositoryAdvisory cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/security-advisories/{ghsa_id} endpoint (Update a repository security advisory)

        Update a repository security advisory using its GitHub Security Advisory (GHSA) identifier.

        In order to update any security advisory, the authenticated user must be a security manager or administrator of that repository,
        or a collaborator on the repository security advisory.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:write' scope to use this endpoint.

        Endpoint: PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}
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

    .PARAMETER Summary
        A short summary of the advisory.

    .PARAMETER Description
        A detailed description of what the advisory impacts.

    .PARAMETER CveId
        The Common Vulnerabilities and Exposures (CVE) ID.

        Body property [ cve_id ]

    .PARAMETER Vulnerabilities
        A product affected by the vulnerability detailed in a repository security advisory.

    .PARAMETER CweIds
        A list of Common Weakness Enumeration (CWE) IDs.

        Body property [ cwe_ids ]

    .PARAMETER Credits
        A list of users receiving credit for their participation in the security advisory.

    .PARAMETER Severity
        The severity of the advisory. You must choose between setting this field or 'cvss_vector_string'.

        Allowed values:
        'critical', 'high', 'medium', 'low'

    .PARAMETER CvssVectorString
        The CVSS vector that calculates the severity of the advisory. You must choose between setting this field or 'severity'.

        Body property [ cvss_vector_string ]

    .PARAMETER State
        The state of the advisory.

        Allowed values:
        'published', 'closed', 'draft'

    .PARAMETER CollaboratingUsers
        A list of usernames who have been granted write access to the advisory.

        Body property [ collaborating_users ]

    .PARAMETER CollaboratingTeams
        A list of team slugs which have been granted write access to the advisory.

        Body property [ collaborating_teams ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubSecurityAdvisoryRepositoryAdvisory -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>'

        Invokes PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}

    .EXAMPLE
        Set-GitHubSecurityAdvisoryRepositoryAdvisory -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>' -Body @{ summary = '<summary>' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/update-repository-advisory
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#update-a-repository-security-advisory
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Set-GitHubSecurityAdvisoryRepositoryAdvisory.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'Credits')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetSecurityAdvisoryRepositoryAdvisory')]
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

        [string]$Summary,

        [string]$Description,

        [string]$CveId,

        [object[]]$Vulnerabilities,

        [string[]]$CweIds,

        [object[]]$Credits,

        [ValidateSet('critical', 'high', 'medium', 'low')]
        [string]$Severity,

        [string]$CvssVectorString,

        [ValidateSet('published', 'closed', 'draft')]
        [string]$State,

        [string[]]$CollaboratingUsers,

        [string[]]$CollaboratingTeams,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; GhsaId = 'ghsa_id' }
        $BodyMap = @{ Summary = 'summary'; Description = 'description'; CveId = 'cve_id'; Vulnerabilities = 'vulnerabilities'; CweIds = 'cwe_ids'; Credits = 'credits'; Severity = 'severity'; CvssVectorString = 'cvss_vector_string'; State = 'state'; CollaboratingUsers = 'collaborating_users'; CollaboratingTeams = 'collaborating_teams' }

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
            Path        = '/repos/{owner}/{repo}/security-advisories/{ghsa_id}'
            OperationId = 'security-advisories/update-repository-advisory'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a repository security advisory')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
