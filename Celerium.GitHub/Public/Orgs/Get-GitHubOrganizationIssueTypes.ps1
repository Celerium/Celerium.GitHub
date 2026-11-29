function Get-GitHubOrganizationIssueTypes {
<#
    .SYNOPSIS
        List issue types for an organization

    .DESCRIPTION
        The Get-GitHubOrganizationIssueTypes cmdlet invokes the GET method of the /orgs/{org}/issue-types endpoint (List issue types for an organization)

        Lists all issue types for an organization. OAuth app tokens and personal access tokens (classic) need the read:org scope to use this endpoint.

        Endpoint: GET /orgs/{org}/issue-types
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationIssueTypes -Org 'github'

        Invokes GET /orgs/{org}/issue-types

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-issue-types
        Category: orgs / issue-types

    .LINK
        https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#list-issue-types-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationIssueTypes.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationIssueTypes')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/issue-types'
            OperationId = 'orgs/list-issue-types'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
