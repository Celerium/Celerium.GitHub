function Set-GitHubRepositoryRepoRuleset {
<#
    .SYNOPSIS
        Update a repository ruleset

    .DESCRIPTION
        The Set-GitHubRepositoryRepoRuleset cmdlet invokes the PUT method of the /repos/{owner}/{repo}/rulesets/{ruleset_id} endpoint (Update a repository ruleset)

        Update a ruleset for a repository.

        Endpoint: PUT /repos/{owner}/{repo}/rulesets/{ruleset_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER RulesetId
        The ID of the ruleset.

        Path parameter [ ruleset_id ]

    .PARAMETER Name
        The name of the ruleset.

    .PARAMETER Target
        The target of the ruleset

        Allowed values:
        'branch', 'tag', 'push'

    .PARAMETER Enforcement
        The enforcement level of the ruleset. 'evaluate' allows admins to test rules before enforcing them. Admins can view insights on the Rule Insights page ('evaluate' is only available with GitHub Enterprise).

        Allowed values:
        'disabled', 'active', 'evaluate'

    .PARAMETER BypassActors
        The actors that can bypass the rules in this ruleset

        Body property [ bypass_actors ]

    .PARAMETER Conditions
        Parameters for a repository ruleset ref name condition

    .PARAMETER Rules
        An array of rules within the ruleset.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        Request body

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryRepoRuleset -Owner 'octocat' -Repo 'Hello-World' -RulesetId 1

        Invokes PUT /repos/{owner}/{repo}/rulesets/{ruleset_id}

    .EXAMPLE
        Set-GitHubRepositoryRepoRuleset -Owner 'octocat' -Repo 'Hello-World' -RulesetId 1 -Body @{ name = 'super cool ruleset' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update-repo-ruleset
        Category: repos / rules

    .LINK
        https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#update-a-repository-ruleset
        https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryRepoRuleset.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'BypassActors')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryRepoRuleset')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RulesetId,

        [string]$Name,

        [ValidateSet('branch', 'tag', 'push')]
        [string]$Target,

        [ValidateSet('disabled', 'active', 'evaluate')]
        [string]$Enforcement,

        [object[]]$BypassActors,

        [object]$Conditions,

        [object[]]$Rules,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RulesetId = 'ruleset_id' }
        $BodyMap = @{ Name = 'name'; Target = 'target'; Enforcement = 'enforcement'; BypassActors = 'bypass_actors'; Conditions = 'conditions'; Rules = 'rules' }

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
            Path        = '/repos/{owner}/{repo}/rulesets/{ruleset_id}'
            OperationId = 'repos/update-repo-ruleset'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Update a repository ruleset')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
