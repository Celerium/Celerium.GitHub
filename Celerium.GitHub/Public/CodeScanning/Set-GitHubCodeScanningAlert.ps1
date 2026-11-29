function Set-GitHubCodeScanningAlert {
<#
    .SYNOPSIS
        Update a code scanning alert

    .DESCRIPTION
        The Set-GitHubCodeScanningAlert cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/code-scanning/alerts/{alert_number} endpoint (Update a code scanning alert)

        Updates the status of a single code scanning alert.
        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: PATCH /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER AlertNumber
        The number that identifies an alert. You can find this at the end of the URL for a code scanning alert within GitHub, and in the 'number' field in the response from the 'GET /repos/{owner}/{repo}/code-scanning/alerts' operation.

        Path parameter [ alert_number ]

    .PARAMETER State
        Sets the state of the code scanning alert. You must provide 'dismissed_reason' when you set the state to 'dismissed'.

        Allowed values:
        'open', 'dismissed'

    .PARAMETER DismissedReason
        Required when the state is dismissed. The reason for dismissing or closing the alert.

        Body property [ dismissed_reason ]

        Allowed values:
        'false positive', 'won't fix', 'used in tests', 'mitigated'

    .PARAMETER DismissedComment
        The dismissal comment associated with the dismissal of the alert.

        Body property [ dismissed_comment ]

    .PARAMETER CreateRequest
        If 'true', attempt to create an alert dismissal request.

        Body property [ create_request ]

    .PARAMETER Assignees
        The list of users to assign to the code scanning alert. An empty array unassigns all previous assignees from the alert.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodeScanningAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1

        Invokes PATCH /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}

    .EXAMPLE
        Set-GitHubCodeScanningAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1 -Body @{ state = 'open' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/update-alert
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-a-code-scanning-alert
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Set-GitHubCodeScanningAlert.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodeScanningAlert')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AlertNumber,

        [ValidateSet('open', 'dismissed')]
        [string]$State,

        [ValidateSet('false positive', 'won''t fix', 'used in tests', 'mitigated')]
        [string]$DismissedReason,

        [string]$DismissedComment,

        [switch]$CreateRequest,

        [string[]]$Assignees,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AlertNumber = 'alert_number' }
        $BodyMap = @{ State = 'state'; DismissedReason = 'dismissed_reason'; DismissedComment = 'dismissed_comment'; CreateRequest = 'create_request'; Assignees = 'assignees' }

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
            elseif ($null -ne $RequestBody) { throw 'The -Body value must be a hashtable or object when it is combined with other body parameters' }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}'
            OperationId = 'code-scanning/update-alert'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a code scanning alert')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
