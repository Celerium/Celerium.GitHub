function Get-GitHubActionsCustomImageVersionsForOrg {
<#
    .SYNOPSIS
        List image versions of a custom image for an organization

    .DESCRIPTION
        The Get-GitHubActionsCustomImageVersionsForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions endpoint (List image versions of a custom image for an organization)

        List image versions of a custom image for an organization.

        OAuth tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ImageDefinitionId
        Image definition ID of custom image

        Path parameter [ image_definition_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsCustomImageVersionsForOrg -Org 'github' -ImageDefinitionId 1

        Invokes GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/list-custom-image-versions-for-org
        Category: actions / hosted-runners

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-image-versions-of-a-custom-image-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCustomImageVersionsForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsCustomImageVersionsForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ImageDefinitionId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ImageDefinitionId = 'image_definition_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions'
            OperationId = 'actions/list-custom-image-versions-for-org'
            PathParameters = $PathValues
            PaginationProperty = 'image_versions'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
