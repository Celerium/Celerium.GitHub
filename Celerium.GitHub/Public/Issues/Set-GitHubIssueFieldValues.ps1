function Set-GitHubIssueFieldValues {
<#
    .SYNOPSIS
        Set issue field values for an issue

    .DESCRIPTION
        The Set-GitHubIssueFieldValues cmdlet invokes the PUT method of the /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values endpoint (Set issue field values for an issue)

        Set custom field values for an issue, replacing any existing values. You can set values for issue fields that have been defined for the repository's owner.

        This endpoint supports the following field data types:
        - 'text': String values for text fields
        - 'single_select': Option names for single-select fields (must match an existing option name)
        - 'number': Numeric values for number fields
        - 'date': ISO 8601 date strings for date fields

        This operation will replace all existing field values with the provided ones. If you want to add field values without replacing existing ones, use the 'POST' endpoint instead.

        Only users with push access to the repository can set issue field values. If you don't have the proper permissions, you'll receive a '403 Forbidden' response.

        This endpoint triggers notifications (https://docs.github.com/github/managing-subscriptions-and-notifications-on-github/about-notifications). Creating content too quickly using this endpoint may result in secondary rate limiting. For more information, see "Rate limits for the API (https://docs.github.com/rest/using-the-rest-api/rate-limits-for-the-rest-api#about-secondary-rate-limits)"
        and "Best practices for using the REST API (https://docs.github.com/rest/guides/best-practices-for-using-the-rest-api)."

        Endpoint: PUT /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values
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

    .PARAMETER IssueFieldValues
        An array of issue field values to set for this issue. Each field value must include the field ID and the value to set. All existing field values will be replaced.

        Body property [ issue_field_values ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubIssueFieldValues -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1

        Invokes PUT /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values

    .EXAMPLE
        Set-GitHubIssueFieldValues -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ issue_field_values = @(@{ key = 'value' }) }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/set-issue-field-values
        Category: issues / issue-field-values

    .LINK
        https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#set-issue-field-values-for-an-issue
        https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueFieldValues.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetIssueFieldValues')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [object[]]$IssueFieldValues,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number' }
        $BodyMap = @{ IssueFieldValues = 'issue_field_values' }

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
            Method      = 'PUT'
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values'
            OperationId = 'issues/set-issue-field-values'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set issue field values for an issue')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
