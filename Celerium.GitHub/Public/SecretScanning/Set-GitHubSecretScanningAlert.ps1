function Set-GitHubSecretScanningAlert {
<#
    .SYNOPSIS
        Update a secret scanning alert

    .DESCRIPTION
        The Set-GitHubSecretScanningAlert cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number} endpoint (Update a secret scanning alert)

        Updates the status of a secret scanning alert in an eligible repository.

        You can also use this endpoint to assign or unassign an alert to a user who has write access to the repository.

        The authenticated user must be an administrator for the repository or for the organization that owns the repository to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'security_events' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.
        [!NOTE]
        If delegated alert dismissal (https://docs.github.com/code-security/how-tos/manage-security-alerts/manage-secret-scanning-alerts/enable-delegated-dismissal) is enabled, resolving or reopening an alert also requires write access to the "Secret scanning alert dismissal requests" permission. Granting the permission to the app alone is not sufficient if the token's permissions exclude it.

        Endpoint: PATCH /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}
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
        Sets the state of the secret scanning alert. You must provide 'resolution' when you set the state to 'resolved'.

        Allowed values:
        'open', 'resolved'

    .PARAMETER Resolution
        Required when the 'state' is 'resolved'. The reason for resolving the alert.

        Allowed values:
        'false_positive', 'wont_fix', 'revoked', 'used_in_tests'

    .PARAMETER ResolutionComment
        An optional comment when closing or reopening an alert. Cannot be updated or deleted.

        Body property [ resolution_comment ]

    .PARAMETER Assignee
        The username of the user to assign to the alert. Set to 'null' to unassign the alert.

    .PARAMETER Validity
        Sets the validity of the secret scanning alert. Can be 'active', 'inactive', or 'null' to clear the override.

        Allowed values:
        'active', 'inactive'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubSecretScanningAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1

        Invokes PATCH /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}

    .EXAMPLE
        Set-GitHubSecretScanningAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1 -Body @{ state = 'open' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/update-alert
        Category: secret-scanning / secret-scanning

    .LINK
        https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#update-a-secret-scanning-alert
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Set-GitHubSecretScanningAlert.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetSecretScanningAlert')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AlertNumber,

        [ValidateSet('open', 'resolved')]
        [string]$State,

        [ValidateSet('false_positive', 'wont_fix', 'revoked', 'used_in_tests')]
        [string]$Resolution,

        [string]$ResolutionComment,

        [string]$Assignee,

        [ValidateSet('active', 'inactive')]
        [string]$Validity,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AlertNumber = 'alert_number' }
        $BodyMap = @{ State = 'state'; Resolution = 'resolution'; ResolutionComment = 'resolution_comment'; Assignee = 'assignee'; Validity = 'validity' }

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
            Path        = '/repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}'
            OperationId = 'secret-scanning/update-alert'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a secret scanning alert')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
