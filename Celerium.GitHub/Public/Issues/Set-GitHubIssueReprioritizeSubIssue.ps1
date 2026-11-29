function Set-GitHubIssueReprioritizeSubIssue {
<#
    .SYNOPSIS
        Reprioritize sub-issue

    .DESCRIPTION
        The Set-GitHubIssueReprioritizeSubIssue cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority endpoint (Reprioritize sub-issue)

        You can use the REST API to reprioritize a sub-issue to a different position in the parent list.

        Endpoint: PATCH /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority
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
        The id of the sub-issue to reprioritize

        Required unless -Body is used

        Body property [ sub_issue_id ]

    .PARAMETER AfterId
        The id of the sub-issue to be prioritized after (either positional argument after OR before should be specified).

        Body property [ after_id ]

    .PARAMETER BeforeId
        The id of the sub-issue to be prioritized before (either positional argument after OR before should be specified).

        Body property [ before_id ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubIssueReprioritizeSubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -SubIssueId 6 -Body @{ key = 'value' }

        Invokes PATCH /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority

    .EXAMPLE
        Set-GitHubIssueReprioritizeSubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ sub_issue_id = 6 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/reprioritize-sub-issue
        Category: issues / sub-issues

    .LINK
        https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#reprioritize-sub-issue
        https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueReprioritizeSubIssue.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetIssueReprioritizeSubIssue')]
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

        [long]$AfterId,

        [long]$BeforeId,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number' }
        $BodyMap = @{ SubIssueId = 'sub_issue_id'; AfterId = 'after_id'; BeforeId = 'before_id' }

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
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority'
            OperationId = 'issues/reprioritize-sub-issue'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Reprioritize sub-issue')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
