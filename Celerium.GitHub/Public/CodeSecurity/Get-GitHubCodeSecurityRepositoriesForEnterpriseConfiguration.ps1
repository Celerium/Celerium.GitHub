function Get-GitHubCodeSecurityRepositoriesForEnterpriseConfiguration {
<#
    .SYNOPSIS
        Get repositories associated with an enterprise code security configuration

    .DESCRIPTION
        The Get-GitHubCodeSecurityRepositoriesForEnterpriseConfiguration cmdlet invokes the GET method of the /enterprises/{enterprise}/code-security/configurations/{configuration_id}/repositories endpoint (Get repositories associated with an enterprise code security configuration)

        Lists the repositories associated with an enterprise code security configuration in an organization.

        The authenticated user must be an administrator of the enterprise in order to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'read:enterprise' scope to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}/repositories
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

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

        Can be: 'all', 'attached', 'attaching', 'removed', 'enforced', 'failed', 'updating', 'removed_by_enterprise', 'enterprise_enforced'

        Query parameter [ status ]

        Default value: all

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeSecurityRepositoriesForEnterpriseConfiguration -Enterprise '<enterprise>' -ConfigurationId 1

        Invokes GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}/repositories

    .EXAMPLE
        Get-GitHubCodeSecurityRepositoriesForEnterpriseConfiguration -Enterprise '<enterprise>' -ConfigurationId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/get-repositories-for-enterprise-configuration
        Category: code-security / configurations
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-repositories-associated-with-an-enterprise-code-security-configuration
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityRepositoriesForEnterpriseConfiguration.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeSecurityRepositoriesForEnterpriseConfiguration')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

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

        $PathMap = @{ Enterprise = 'enterprise'; ConfigurationId = 'configuration_id' }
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
            Path        = '/enterprises/{enterprise}/code-security/configurations/{configuration_id}/repositories'
            OperationId = 'code-security/get-repositories-for-enterprise-configuration'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
