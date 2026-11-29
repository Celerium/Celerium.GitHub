function Get-GitHubOidcCustomPropertyInclusionsForOrg {
<#
    .SYNOPSIS
        List OIDC custom property inclusions for an organization

    .DESCRIPTION
        The Get-GitHubOidcCustomPropertyInclusionsForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/oidc/customization/properties/repo endpoint (List OIDC custom property inclusions for an organization)

        Lists the repository custom properties that are included in the OIDC token for repository actions in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/oidc/customization/properties/repo
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOidcCustomPropertyInclusionsForOrg -Org 'github'

        Invokes GET /orgs/{org}/actions/oidc/customization/properties/repo

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: oidc/list-oidc-custom-property-inclusions-for-org
        Category: actions / oidc

    .LINK
        https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomPropertyInclusionsForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOidcCustomPropertyInclusionsForOrg')]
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
            Path        = '/orgs/{org}/actions/oidc/customization/properties/repo'
            OperationId = 'oidc/list-oidc-custom-property-inclusions-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
