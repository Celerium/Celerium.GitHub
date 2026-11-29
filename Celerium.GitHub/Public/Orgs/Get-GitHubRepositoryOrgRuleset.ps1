function Get-GitHubRepositoryOrgRuleset {
<#
    .SYNOPSIS
        Get an organization repository ruleset

    .DESCRIPTION
        The Get-GitHubRepositoryOrgRuleset cmdlet invokes the GET method of the /orgs/{org}/rulesets/{ruleset_id} endpoint (Get an organization repository ruleset)

        Get a repository ruleset for an organization.

        Note: To prevent leaking sensitive information, the 'bypass_actors' property is only returned if the user
        making the API request has write access to the ruleset.

        Endpoint: GET /orgs/{org}/rulesets/{ruleset_id}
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
        Get-GitHubRepositoryOrgRuleset -Org 'github' -RulesetId 1

        Invokes GET /orgs/{org}/rulesets/{ruleset_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-org-ruleset
        Category: orgs / rules

    .LINK
        https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-an-organization-repository-ruleset
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleset.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryOrgRuleset')]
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
            Method      = 'GET'
            Path        = '/orgs/{org}/rulesets/{ruleset_id}'
            OperationId = 'repos/get-org-ruleset'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
