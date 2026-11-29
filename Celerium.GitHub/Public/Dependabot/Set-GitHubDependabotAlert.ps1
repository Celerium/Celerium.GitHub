function Set-GitHubDependabotAlert {
<#
    .SYNOPSIS
        Update a Dependabot alert

    .DESCRIPTION
        The Set-GitHubDependabotAlert cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/dependabot/alerts/{alert_number} endpoint (Update a Dependabot alert)

        The authenticated user must have access to security alerts for the repository to use this endpoint. For more information, see "Granting access to security alerts (https://docs.github.com/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-security-and-analysis-settings-for-your-repository#granting-access-to-security-alerts)."

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Endpoint: PATCH /repos/{owner}/{repo}/dependabot/alerts/{alert_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER AlertNumber
        The number that identifies a Dependabot alert in its repository.
        You can find this at the end of the URL for a Dependabot alert within GitHub,
        or in 'number' fields in the response from the
        'GET /repos/{owner}/{repo}/dependabot/alerts' operation.

        Path parameter [ alert_number ]

    .PARAMETER State
        The state of the Dependabot alert.
        A 'dismissed_reason' must be provided when setting the state to 'dismissed'.

        Allowed values:
        'dismissed', 'open'

    .PARAMETER DismissedReason
        Required when 'state' is 'dismissed'. A reason for dismissing the alert.

        Body property [ dismissed_reason ]

        Allowed values:
        'fix_started', 'inaccurate', 'no_bandwidth', 'not_used', 'tolerable_risk'

    .PARAMETER DismissedComment
        An optional comment associated with dismissing the alert.

        Body property [ dismissed_comment ]

    .PARAMETER Assignees
        Usernames to assign to this Dependabot Alert.
        Pass one or more user logins to _replace_ the set of assignees on this alert.
        Send an empty array ('[]') to clear all assignees from the alert.
        To assign an AI agent, include the bot login (for example, 'copilot-swe-agent[bot]').

    .PARAMETER AgentAssignment
        Parameters for AI agent assignment. Only used when an agent bot login is
        included in 'assignees'. Ignored when no agent is being assigned.

        Body property [ agent_assignment ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubDependabotAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1

        Invokes PATCH /repos/{owner}/{repo}/dependabot/alerts/{alert_number}

    .EXAMPLE
        Set-GitHubDependabotAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1 -Body @{ state = 'dismissed' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/update-alert
        Category: dependabot / alerts

    .LINK
        https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#update-a-dependabot-alert
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotAlert.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetDependabotAlert')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AlertNumber,

        [ValidateSet('dismissed', 'open')]
        [string]$State,

        [ValidateSet('fix_started', 'inaccurate', 'no_bandwidth', 'not_used', 'tolerable_risk')]
        [string]$DismissedReason,

        [string]$DismissedComment,

        [string[]]$Assignees,

        [object]$AgentAssignment,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AlertNumber = 'alert_number' }
        $BodyMap = @{ State = 'state'; DismissedReason = 'dismissed_reason'; DismissedComment = 'dismissed_comment'; Assignees = 'assignees'; AgentAssignment = 'agent_assignment' }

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
            Path        = '/repos/{owner}/{repo}/dependabot/alerts/{alert_number}'
            OperationId = 'dependabot/update-alert'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a Dependabot alert')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
