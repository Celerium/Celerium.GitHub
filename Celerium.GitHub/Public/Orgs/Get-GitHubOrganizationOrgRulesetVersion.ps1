function Get-GitHubOrganizationOrgRulesetVersion {
<#
    .SYNOPSIS
        Get organization ruleset version

    .DESCRIPTION
        The Get-GitHubOrganizationOrgRulesetVersion cmdlet invokes the GET method of the /orgs/{org}/rulesets/{ruleset_id}/history/{version_id} endpoint (Get organization ruleset version)

        Get a version of an organization ruleset.

        Endpoint: GET /orgs/{org}/rulesets/{ruleset_id}/history/{version_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RulesetId
        The ID of the ruleset.

        Path parameter [ ruleset_id ]

    .PARAMETER VersionId
        The ID of the version

        Path parameter [ version_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationOrgRulesetVersion -Org 'github' -RulesetId 1 -VersionId 1

        Invokes GET /orgs/{org}/rulesets/{ruleset_id}/history/{version_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/get-org-ruleset-version
        Category: orgs / rules

    .LINK
        https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-version
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRulesetVersion.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationOrgRulesetVersion')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RulesetId,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$VersionId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RulesetId = 'ruleset_id'; VersionId = 'version_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/rulesets/{ruleset_id}/history/{version_id}'
            OperationId = 'orgs/get-org-ruleset-version'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
