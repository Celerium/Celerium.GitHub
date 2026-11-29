function New-GitHubCodeScanningUploadSarif {
<#
    .SYNOPSIS
        Upload an analysis as SARIF data

    .DESCRIPTION
        The New-GitHubCodeScanningUploadSarif cmdlet invokes the POST method of the /repos/{owner}/{repo}/code-scanning/sarifs endpoint (Upload an analysis as SARIF data)

        Uploads SARIF data containing the results of a code scanning analysis to make the results available in a repository. For troubleshooting information, see "Troubleshooting SARIF uploads (https://docs.github.com/code-security/code-scanning/troubleshooting-sarif)."

        There are two places where you can upload code scanning results.
        - If you upload to a pull request, for example '--ref refs/pull/42/merge' or '--ref refs/pull/42/head', then the results appear as alerts in a pull request check. For more information, see "Triaging code scanning alerts in pull requests (/code-security/secure-coding/triaging-code-scanning-alerts-in-pull-requests)."
        - If you upload to a branch, for example '--ref refs/heads/my-branch', then the results appear in the Security tab for your repository. For more information, see "Managing code scanning alerts for your repository (/code-security/secure-coding/managing-code-scanning-alerts-for-your-repository#viewing-the-alerts-for-a-repository)."

        You must compress the SARIF-formatted analysis data that you want to upload, using 'gzip', and then encode it as a Base64 format string. For example:

        gzip -c analysis-data.sarif | base64 -w0

        SARIF upload supports a maximum number of entries per the following data objects, and an analysis will be rejected if any of these objects is above its maximum value. For some objects, there are additional values over which the entries will be ignored while keeping the most important entries whenever applicable.
        To get the most out of your analysis when it includes data above the supported limits, try to optimize the analysis configuration. For example, for the CodeQL tool, identify and remove the most noisy queries. For more information, see "SARIF results exceed one or more limits (https://docs.github.com/code-security/code-scanning/troubleshooting-sarif/results-exceed-limit)."

        | SARIF data | Maximum values | Additional limits |
        |----------------------------------|:------------------:|----------------------------------------------------------------------------------|
        | Runs per file | 20 | |
        | Results per run | 25,000 | Only the top 5,000 results will be included, prioritized by severity. |
        | Rules per run | 25,000 | |
        | Tool extensions per run | 100 | |
        | Thread Flow Locations per result | 10,000 | Only the top 1,000 Thread Flow Locations will be included, using prioritization. |
        | Location per result | 1,000 | Only 100 locations will be included. |
        | Tags per rule | 20 | Only 10 tags will be included. |

        The '202 Accepted' response includes an 'id' value.
        You can use this ID to check the status of the upload by using it in the '/sarifs/{sarif_id}' endpoint.
        For more information, see "Get information about a SARIF upload (/rest/code-scanning/code-scanning#get-information-about-a-sarif-upload)."

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        This endpoint is limited to 1,000 requests per hour for each user or app installation calling it.

        Endpoint: POST /repos/{owner}/{repo}/code-scanning/sarifs
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER CommitSha
        The SHA of the commit to which the analysis you are uploading relates.

        Required unless -Body is used

        Body property [ commit_sha ]

    .PARAMETER Ref
        The full Git reference, formatted as 'refs/heads/<branch name>',
        'refs/tags/<tag>', 'refs/pull/<number>/merge', or 'refs/pull/<number>/head'.

        Required unless -Body is used

    .PARAMETER Sarif
        A Base64 string representing the SARIF file to upload. You must first compress your SARIF file using 'gzip' (http://www.gnu.org/software/gzip/manual/gzip.html) and then translate the contents of the file into a Base64 encoding string. For more information, see "SARIF support for code scanning (https://docs.github.com/code-security/secure-coding/sarif-support-for-code-scanning)."

        Required unless -Body is used

    .PARAMETER CheckoutUri
        The base directory used in the analysis, as it appears in the SARIF file.
        This property is used to convert file paths from absolute to relative, so that alerts can be mapped to their correct location in the repository.

        Body property [ checkout_uri ]

    .PARAMETER StartedAt
        The time that the analysis run began. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Body property [ started_at ]

    .PARAMETER ToolName
        The name of the tool used to generate the code scanning analysis. If this parameter is not used, the tool name defaults to "API". If the uploaded SARIF contains a tool GUID, this will be available for filtering using the 'tool_guid' parameter of operations such as 'GET /repos/{owner}/{repo}/code-scanning/alerts'.

        Body property [ tool_name ]

    .PARAMETER Validate
        Whether the SARIF file will be validated according to the code scanning specifications.
        This parameter is intended to help integrators ensure that the uploaded SARIF files are correctly rendered by code scanning.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodeScanningUploadSarif -Owner 'octocat' -Repo 'Hello-World' -CommitSha '4b6472266afd7b471e86085a6659e8c7f2b119da' -Ref 'refs/heads/master' -Sarif '<sarif>' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/code-scanning/sarifs

    .EXAMPLE
        New-GitHubCodeScanningUploadSarif -Owner 'octocat' -Repo 'Hello-World' -Body @{ commit_sha = '4b6472266afd7b471e86085a6659e8c7f2b119da' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/upload-sarif
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#upload-an-analysis-as-sarif-data
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/New-GitHubCodeScanningUploadSarif.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodeScanningUploadSarif')]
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
        [string]$CommitSha,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Ref,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Sarif,

        [string]$CheckoutUri,

        [string]$StartedAt,

        [string]$ToolName,

        [switch]$Validate,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ CommitSha = 'commit_sha'; Ref = 'ref'; Sarif = 'sarif'; CheckoutUri = 'checkout_uri'; StartedAt = 'started_at'; ToolName = 'tool_name'; Validate = 'validate' }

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
            Path        = '/repos/{owner}/{repo}/code-scanning/sarifs'
            OperationId = 'code-scanning/upload-sarif'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Upload an analysis as SARIF data')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
