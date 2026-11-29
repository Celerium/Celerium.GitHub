function New-GitHubSecurityAdvisoryRepositoryAdvisory {
<#
    .SYNOPSIS
        Create a repository security advisory

    .DESCRIPTION
        The New-GitHubSecurityAdvisoryRepositoryAdvisory cmdlet invokes the POST method of the /repos/{owner}/{repo}/security-advisories endpoint (Create a repository security advisory)

        Creates a new repository security advisory.

        In order to create a draft repository security advisory, the authenticated user must be a security manager or administrator of that repository.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:write' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/security-advisories
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Summary
        A short summary of the advisory.

        Required unless -Body is used

    .PARAMETER Description
        A detailed description of what the advisory impacts.

        Required unless -Body is used

    .PARAMETER Vulnerabilities
        A product affected by the vulnerability detailed in a repository security advisory.

        Required unless -Body is used

    .PARAMETER CveId
        The Common Vulnerabilities and Exposures (CVE) ID.

        Body property [ cve_id ]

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

    .PARAMETER StartPrivateFork
        Whether to create a temporary private fork of the repository to collaborate on a fix.

        Body property [ start_private_fork ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubSecurityAdvisoryRepositoryAdvisory -Owner 'octocat' -Repo 'Hello-World' -Summary 'A new important advisory' -Description 'A more in-depth description of what the problem is.' -Vulnerabilities @(@{ key = 'value' }) -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/security-advisories

    .EXAMPLE
        New-GitHubSecurityAdvisoryRepositoryAdvisory -Owner 'octocat' -Repo 'Hello-World' -Body @{ summary = 'A new important advisory' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/create-repository-advisory
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-repository-security-advisory
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryRepositoryAdvisory.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'Credits')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewSecurityAdvisoryRepositoryAdvisory')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Summary,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Description,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object[]]$Vulnerabilities,

        [string]$CveId,

        [string[]]$CweIds,

        [object[]]$Credits,

        [ValidateSet('critical', 'high', 'medium', 'low')]
        [string]$Severity,

        [string]$CvssVectorString,

        [switch]$StartPrivateFork,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Summary = 'summary'; Description = 'description'; Vulnerabilities = 'vulnerabilities'; CveId = 'cve_id'; CweIds = 'cwe_ids'; Credits = 'credits'; Severity = 'severity'; CvssVectorString = 'cvss_vector_string'; StartPrivateFork = 'start_private_fork' }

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
            Path        = '/repos/{owner}/{repo}/security-advisories'
            OperationId = 'security-advisories/create-repository-advisory'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a repository security advisory')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
