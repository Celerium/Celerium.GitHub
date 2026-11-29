function New-GitHubActionsOrgActionsPolicy {
<#
    .SYNOPSIS
        Create an organization Actions policy

    .DESCRIPTION
        The New-GitHubActionsOrgActionsPolicy cmdlet invokes the POST method of the /orgs/{org}/actions/policies endpoint (Create an organization Actions policy)

        Create an Actions policy for an organization.
        Omitting 'workflow_path' targets all workflows without storing an explicit condition.

        Endpoint: POST /orgs/{org}/actions/policies
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the policy.

        Required unless -Body is used

    .PARAMETER Enforcement
        The enforcement level of the ruleset. 'evaluate' allows admins to test rules before enforcing them. Admins can view insights on the Rule Insights page ('evaluate' is only available with GitHub Enterprise).

        Required unless -Body is used

        Allowed values:
        'disabled', 'active', 'evaluate'

    .PARAMETER Conditions
        Conditions for an organization Actions policy. The conditions object should contain one of
        'repository_name', 'repository_id', or 'repository_property', and may also contain 'workflow_path'.

    .PARAMETER Rules
        An array of rules within the policy.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        Request body

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubActionsOrgActionsPolicy -Org 'github' -Name 'Require approved actors' -Enforcement 'disabled' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/actions/policies

    .EXAMPLE
        New-GitHubActionsOrgActionsPolicy -Org 'github' -Body @{ name = 'Require approved actors' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/create-org-actions-policy
        Category: actions / policies

    .LINK
        https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#create-an-organization-actions-policy
        https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsOrgActionsPolicy.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewActionsOrgActionsPolicy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('disabled', 'active', 'evaluate')]
        [string]$Enforcement,

        [object]$Conditions,

        [object[]]$Rules,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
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
            Method      = 'POST'
            Path        = '/orgs/{org}/actions/policies'
            OperationId = 'actions/create-org-actions-policy'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an organization Actions policy')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
