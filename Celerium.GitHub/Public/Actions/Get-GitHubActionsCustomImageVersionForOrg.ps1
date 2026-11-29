function Get-GitHubActionsCustomImageVersionForOrg {
<#
    .SYNOPSIS
        Get an image version of a custom image for GitHub Actions Hosted Runners

    .DESCRIPTION
        The Get-GitHubActionsCustomImageVersionForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version} endpoint (Get an image version of a custom image for GitHub Actions Hosted Runners)

        Get an image version of a custom image for GitHub Actions Hosted Runners.

        OAuth tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ImageDefinitionId
        Image definition ID of custom image

        Path parameter [ image_definition_id ]

    .PARAMETER Version
        Version of a custom image

        Path parameter [ version ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsCustomImageVersionForOrg -Org 'github' -ImageDefinitionId 1 -Version '<version>'

        Invokes GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-custom-image-version-for-org
        Category: actions / hosted-runners

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-an-image-version-of-a-custom-image-for-github-actions-hosted-runners
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCustomImageVersionForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsCustomImageVersionForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ImageDefinitionId,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Version,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ImageDefinitionId = 'image_definition_id'; Version = 'version' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}'
            OperationId = 'actions/get-custom-image-version-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
