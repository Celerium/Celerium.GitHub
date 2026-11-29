function Set-GitHubActionsRepoActionsPolicy {
<#
    .SYNOPSIS
        Update a repository Actions policy

    .DESCRIPTION
        The Set-GitHubActionsRepoActionsPolicy cmdlet invokes the PUT method of the /repos/{owner}/{repo}/actions/policies/{policy_id} endpoint (Update a repository Actions policy)

        Update an Actions policy for a repository.
        Omitting 'workflow_path' preserves the policy's existing workflow targeting.

        Endpoint: PUT /repos/{owner}/{repo}/actions/policies/{policy_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PolicyId
        The ID of the policy.

        Path parameter [ policy_id ]

    .PARAMETER Name
        The name of the policy.

    .PARAMETER Enforcement
        The enforcement level of the ruleset. 'evaluate' allows admins to test rules before enforcing them. Admins can view insights on the Rule Insights page ('evaluate' is only available with GitHub Enterprise).

        Allowed values:
        'disabled', 'active', 'evaluate'

    .PARAMETER Conditions
        Conditions for a repository Actions policy. The object may be empty to preserve or use the
        default workflow targeting, or contain only 'workflow_path'.

    .PARAMETER Rules
        An array of rules within the policy.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        Request body

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsRepoActionsPolicy -Owner 'octocat' -Repo 'Hello-World' -PolicyId 1

        Invokes PUT /repos/{owner}/{repo}/actions/policies/{policy_id}

    .EXAMPLE
        Set-GitHubActionsRepoActionsPolicy -Owner 'octocat' -Repo 'Hello-World' -PolicyId 1 -Body @{ name = 'Updated policy name' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/update-repo-actions-policy
        Category: actions / policies

    .LINK
        https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#update-a-repository-actions-policy
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsRepoActionsPolicy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsRepoActionsPolicy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PolicyId,

        [string]$Name,

        [ValidateSet('disabled', 'active', 'evaluate')]
        [string]$Enforcement,

        [object]$Conditions,

        [object[]]$Rules,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PolicyId = 'policy_id' }
        $BodyMap = @{ Name = 'name'; Enforcement = 'enforcement'; Conditions = 'conditions'; Rules = 'rules' }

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
            Path        = '/repos/{owner}/{repo}/actions/policies/{policy_id}'
            OperationId = 'actions/update-repo-actions-policy'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Update a repository Actions policy')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
