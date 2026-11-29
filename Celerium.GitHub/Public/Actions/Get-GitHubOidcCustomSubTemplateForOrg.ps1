function Get-GitHubOidcCustomSubTemplateForOrg {
<#
    .SYNOPSIS
        Get the customization template for an OIDC subject claim for an organization

    .DESCRIPTION
        The Get-GitHubOidcCustomSubTemplateForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/oidc/customization/sub endpoint (Get the customization template for an OIDC subject claim for an organization)

        Gets the customization template for an OpenID Connect (OIDC) subject claim.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/oidc/customization/sub
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOidcCustomSubTemplateForOrg -Org 'github'

        Invokes GET /orgs/{org}/actions/oidc/customization/sub

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: oidc/get-oidc-custom-sub-template-for-org
        Category: actions / oidc

    .LINK
        https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#get-the-customization-template-for-an-oidc-subject-claim-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomSubTemplateForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOidcCustomSubTemplateForOrg')]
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
            Path        = '/orgs/{org}/actions/oidc/customization/sub'
            OperationId = 'oidc/get-oidc-custom-sub-template-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
