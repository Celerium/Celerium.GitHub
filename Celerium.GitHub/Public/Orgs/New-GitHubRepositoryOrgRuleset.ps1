function New-GitHubRepositoryOrgRuleset {
<#
    .SYNOPSIS
        Create an organization repository ruleset

    .DESCRIPTION
        The New-GitHubRepositoryOrgRuleset cmdlet invokes the POST method of the /orgs/{org}/rulesets endpoint (Create an organization repository ruleset)

        Create a repository ruleset for an organization.

        Endpoint: POST /orgs/{org}/rulesets
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the ruleset.

        Required unless -Body is used

    .PARAMETER Enforcement
        The enforcement level of the ruleset. 'evaluate' allows admins to test rules before enforcing them. Admins can view insights on the Rule Insights page ('evaluate' is only available with GitHub Enterprise).

        Required unless -Body is used

        Allowed values:
        'disabled', 'active', 'evaluate'

    .PARAMETER Target
        The target of the ruleset

        Default value: branch

        Allowed values:
        'branch', 'tag', 'push', 'repository'

    .PARAMETER BypassActors
        The actors that can bypass the rules in this ruleset

        Body property [ bypass_actors ]

    .PARAMETER Conditions
        Conditions for an organization ruleset.
        The branch and tag rulesets conditions object should contain both 'repository_name' and 'ref_name' properties, or both 'repository_id' and 'ref_name' properties, or both 'repository_property' and 'ref_name' properties.
        The push rulesets conditions object does not require the 'ref_name' property.
        For repository policy rulesets, the conditions object should only contain the 'repository_name', the 'repository_id', or the 'repository_property'.

    .PARAMETER Rules
        An array of rules within the ruleset.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        Request body

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryOrgRuleset -Org 'github' -Name 'super cool ruleset' -Enforcement 'disabled' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/rulesets

    .EXAMPLE
        New-GitHubRepositoryOrgRuleset -Org 'github' -Body @{ name = 'super cool ruleset' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-org-ruleset
        Category: orgs / rules

    .LINK
        https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubRepositoryOrgRuleset.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'BypassActors')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryOrgRuleset')]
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

        [ValidateSet('branch', 'tag', 'push', 'repository')]
        [string]$Target,

        [object[]]$BypassActors,

        [object]$Conditions,

        [object[]]$Rules,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; Enforcement = 'enforcement'; Target = 'target'; BypassActors = 'bypass_actors'; Conditions = 'conditions'; Rules = 'rules' }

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
            Path        = '/orgs/{org}/rulesets'
            OperationId = 'repos/create-org-ruleset'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an organization repository ruleset')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
