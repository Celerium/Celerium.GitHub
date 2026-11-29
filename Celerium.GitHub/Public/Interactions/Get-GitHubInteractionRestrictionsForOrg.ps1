function Get-GitHubInteractionRestrictionsForOrg {
<#
    .SYNOPSIS
        Get interaction restrictions for an organization

    .DESCRIPTION
        The Get-GitHubInteractionRestrictionsForOrg cmdlet invokes the GET method of the /orgs/{org}/interaction-limits endpoint (Get interaction restrictions for an organization)

        Shows which type of GitHub user can interact with this organization and when the restriction expires. If there is no restrictions, you will see an empty response.

        Endpoint: GET /orgs/{org}/interaction-limits
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubInteractionRestrictionsForOrg -Org 'github'

        Invokes GET /orgs/{org}/interaction-limits

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/get-restrictions-for-org
        Category: interactions / orgs

    .LINK
        https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-interaction-restrictions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionRestrictionsForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHInteractionRestrictionsForOrg')]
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
            Path        = '/orgs/{org}/interaction-limits'
            OperationId = 'interactions/get-restrictions-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
