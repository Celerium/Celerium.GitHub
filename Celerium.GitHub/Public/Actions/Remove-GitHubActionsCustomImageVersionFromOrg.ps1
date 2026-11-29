function Remove-GitHubActionsCustomImageVersionFromOrg {
<#
    .SYNOPSIS
        Delete an image version of custom image from the organization

    .DESCRIPTION
        The Remove-GitHubActionsCustomImageVersionFromOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version} endpoint (Delete an image version of custom image from the organization)

        Delete an image version of custom image from the organization.

        OAuth tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}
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
        Remove-GitHubActionsCustomImageVersionFromOrg -Org 'github' -ImageDefinitionId 1 -Version '<version>'

        Invokes DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/delete-custom-image-version-from-org
        Category: actions / hosted-runners

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-an-image-version-of-custom-image-from-the-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsCustomImageVersionFromOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsCustomImageVersionFromOrg')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}'
            OperationId = 'actions/delete-custom-image-version-from-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an image version of custom image from the organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
