function Get-GitHubOrganizationImmutableReleasesSettings {
<#
    .SYNOPSIS
        Get immutable releases settings for an organization

    .DESCRIPTION
        The Get-GitHubOrganizationImmutableReleasesSettings cmdlet invokes the GET method of the /orgs/{org}/settings/immutable-releases endpoint (Get immutable releases settings for an organization)

        Gets the immutable releases policy for repositories in an organization.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' or 'repo' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/settings/immutable-releases
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationImmutableReleasesSettings -Org 'github'

        Invokes GET /orgs/{org}/settings/immutable-releases

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/get-immutable-releases-settings
        Category: orgs / orgs

    .LINK
        https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#get-immutable-releases-settings-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationImmutableReleasesSettings.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationImmutableReleasesSettings')]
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
            Path        = '/orgs/{org}/settings/immutable-releases'
            OperationId = 'orgs/get-immutable-releases-settings'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
