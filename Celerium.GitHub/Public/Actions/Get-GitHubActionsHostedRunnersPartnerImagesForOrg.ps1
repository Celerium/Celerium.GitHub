function Get-GitHubActionsHostedRunnersPartnerImagesForOrg {
<#
    .SYNOPSIS
        Get partner images for GitHub-hosted runners in an organization

    .DESCRIPTION
        The Get-GitHubActionsHostedRunnersPartnerImagesForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/hosted-runners/images/partner endpoint (Get partner images for GitHub-hosted runners in an organization)

        Get the list of partner images available for GitHub-hosted runners for an organization.

        Endpoint: GET /orgs/{org}/actions/hosted-runners/images/partner
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsHostedRunnersPartnerImagesForOrg -Org 'github'

        Invokes GET /orgs/{org}/actions/hosted-runners/images/partner

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-hosted-runners-partner-images-for-org
        Category: actions / hosted-runners

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-partner-images-for-github-hosted-runners-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsHostedRunnersPartnerImagesForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsHostedRunnersPartnerImagesForOrg')]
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
            Path        = '/orgs/{org}/actions/hosted-runners/images/partner'
            OperationId = 'actions/get-hosted-runners-partner-images-for-org'
            PathParameters = $PathValues
            PaginationProperty = 'images'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
