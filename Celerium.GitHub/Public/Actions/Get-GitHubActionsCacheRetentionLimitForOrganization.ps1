function Get-GitHubActionsCacheRetentionLimitForOrganization {
<#
    .SYNOPSIS
        Get GitHub Actions cache retention limit for an organization

    .DESCRIPTION
        The Get-GitHubActionsCacheRetentionLimitForOrganization cmdlet invokes the GET method of the /organizations/{org}/actions/cache/retention-limit endpoint (Get GitHub Actions cache retention limit for an organization)

        Gets GitHub Actions cache retention limit for an organization. All repositories under this
        organization may not set a higher cache retention limit.

        OAuth tokens and personal access tokens (classic) need the 'admin:organization' scope to use this endpoint.

        Endpoint: GET /organizations/{org}/actions/cache/retention-limit
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsCacheRetentionLimitForOrganization -Org 'github'

        Invokes GET /organizations/{org}/actions/cache/retention-limit

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-actions-cache-retention-limit-for-organization
        Category: actions / cache

    .LINK
        https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheRetentionLimitForOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsCacheRetentionLimitForOrganization')]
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
            Path        = '/organizations/{org}/actions/cache/retention-limit'
            OperationId = 'actions/get-actions-cache-retention-limit-for-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
