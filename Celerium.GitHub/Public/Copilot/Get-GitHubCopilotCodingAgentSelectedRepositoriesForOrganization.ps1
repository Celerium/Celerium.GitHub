function Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization {
<#
    .SYNOPSIS
        List repositories enabled for Copilot cloud agent in an organization

    .DESCRIPTION
        The Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization cmdlet invokes the GET method of the /orgs/{org}/copilot/coding-agent/permissions/repositories endpoint (List repositories enabled for Copilot cloud agent in an organization)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Lists the selected repositories that are enabled for Copilot cloud agent in an organization.

        Organization owners and members with a custom organization role that includes
        either the 'View organization Copilot cloud agent settings' or 'Manage organization
        Copilot cloud agent settings' permission can use this endpoint when the coding agent
        repository policy is set to 'selected' to see which repositories have been enabled.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/copilot/coding-agent/permissions/repositories
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization -Org 'github'

        Invokes GET /orgs/{org}/copilot/coding-agent/permissions/repositories

    .EXAMPLE
        Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/list-copilot-coding-agent-selected-repositories-for-organization
        Category: copilot / copilot-coding-agent-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#list-repositories-enabled-for-copilot-cloud-agent-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotCodingAgentSelectedRepositoriesForOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/copilot/coding-agent/permissions/repositories'
            OperationId = 'copilot/list-copilot-coding-agent-selected-repositories-for-organization'
            PathParameters = $PathValues
            PaginationProperty = 'repositories'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
