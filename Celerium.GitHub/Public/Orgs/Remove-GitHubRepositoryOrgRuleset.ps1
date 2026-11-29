function Remove-GitHubRepositoryOrgRuleset {
<#
    .SYNOPSIS
        Delete an organization repository ruleset

    .DESCRIPTION
        The Remove-GitHubRepositoryOrgRuleset cmdlet invokes the DELETE method of the /orgs/{org}/rulesets/{ruleset_id} endpoint (Delete an organization repository ruleset)

        Delete a ruleset for an organization.

        Endpoint: DELETE /orgs/{org}/rulesets/{ruleset_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RulesetId
        The ID of the ruleset.

        Path parameter [ ruleset_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubRepositoryOrgRuleset -Org 'github' -RulesetId 1

        Invokes DELETE /orgs/{org}/rulesets/{ruleset_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/delete-org-ruleset
        Category: orgs / rules

    .LINK
        https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#delete-an-organization-repository-ruleset
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubRepositoryOrgRuleset.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveRepositoryOrgRuleset')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RulesetId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RulesetId = 'ruleset_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/rulesets/{ruleset_id}'
            OperationId = 'repos/delete-org-ruleset'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an organization repository ruleset')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
