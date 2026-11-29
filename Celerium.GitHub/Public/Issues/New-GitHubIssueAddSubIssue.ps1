function New-GitHubIssueAddSubIssue {
<#
    .SYNOPSIS
        Add sub-issue

    .DESCRIPTION
        The New-GitHubIssueAddSubIssue cmdlet invokes the POST method of the /repos/{owner}/{repo}/issues/{issue_number}/sub_issues endpoint (Add sub-issue)

        You can use the REST API to add sub-issues to issues.

        Creating content too quickly using this endpoint may result in secondary rate limiting.
        For more information, see "Rate limits for the API (https://docs.github.com/rest/using-the-rest-api/rate-limits-for-the-rest-api#about-secondary-rate-limits)"
        and "Best practices for using the REST API (https://docs.github.com/rest/guides/best-practices-for-using-the-rest-api)."

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown body. Response will include 'body'. This is the default if you do not pass any specific media type.
        - 'application/vnd.github.text+json': Returns a text only representation of the markdown body. Response will include 'body_text'.
        - 'application/vnd.github.html+json': Returns HTML rendered from the body's markdown. Response will include 'body_html'.
        - 'application/vnd.github.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.

        Endpoint: POST /repos/{owner}/{repo}/issues/{issue_number}/sub_issues
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER IssueNumber
        The number that identifies the issue.

        Path parameter [ issue_number ]

    .PARAMETER SubIssueId
        The id of the sub-issue to add. The sub-issue must belong to the same repository owner as the parent issue

        Required unless -Body is used

        Body property [ sub_issue_id ]

    .PARAMETER ReplaceParent
        Option that, when true, instructs the operation to replace the sub-issues current parent issue

        Body property [ replace_parent ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubIssueAddSubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -SubIssueId 1 -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/issues/{issue_number}/sub_issues

    .EXAMPLE
        New-GitHubIssueAddSubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ sub_issue_id = 1 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/add-sub-issue
        Category: issues / sub-issues

    .LINK
        https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#add-sub-issue
        https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueAddSubIssue.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewIssueAddSubIssue')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long]$SubIssueId,

        [switch]$ReplaceParent,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number' }
        $BodyMap = @{ SubIssueId = 'sub_issue_id'; ReplaceParent = 'replace_parent' }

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
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/sub_issues'
            OperationId = 'issues/add-sub-issue'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add sub-issue')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
