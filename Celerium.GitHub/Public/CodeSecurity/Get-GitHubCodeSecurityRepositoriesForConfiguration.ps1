function Get-GitHubCodeSecurityRepositoriesForConfiguration {
<#
    .SYNOPSIS
        Get repositories associated with a code security configuration

    .DESCRIPTION
        The Get-GitHubCodeSecurityRepositoriesForConfiguration cmdlet invokes the GET method of the /orgs/{org}/code-security/configurations/{configuration_id}/repositories endpoint (Get repositories associated with a code security configuration)

        Lists the repositories associated with a code security configuration in an organization.

        The authenticated user must be an administrator or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/code-security/configurations/{configuration_id}/repositories
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ConfigurationId
        The unique identifier of the code security configuration.

        Path parameter [ configuration_id ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER Status
        A comma-separated list of statuses. If specified, only repositories with these attachment statuses will be returned.

        Can be: 'all', 'attached', 'attaching', 'detached', 'removed', 'enforced', 'failed', 'updating', 'removed_by_enterprise', 'enterprise_enforced'

        Query parameter [ status ]

        Default value: all

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeSecurityRepositoriesForConfiguration -Org 'github' -ConfigurationId 1

        Invokes GET /orgs/{org}/code-security/configurations/{configuration_id}/repositories

    .EXAMPLE
        Get-GitHubCodeSecurityRepositoriesForConfiguration -Org 'github' -ConfigurationId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/get-repositories-for-configuration
        Category: code-security / configurations

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-repositories-associated-with-a-code-security-configuration
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityRepositoriesForConfiguration.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeSecurityRepositoriesForConfiguration')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ConfigurationId,

        [long]$PerPage,

        [string]$Before,

        [string]$After,

        [string]$Status,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ConfigurationId = 'configuration_id' }
        $QueryMap = @{ PerPage = 'per_page'; Before = 'before'; After = 'after'; Status = 'status' }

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
            Path        = '/orgs/{org}/code-security/configurations/{configuration_id}/repositories'
            OperationId = 'code-security/get-repositories-for-configuration'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
