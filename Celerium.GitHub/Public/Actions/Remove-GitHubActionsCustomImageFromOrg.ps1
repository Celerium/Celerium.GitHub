function Remove-GitHubActionsCustomImageFromOrg {
<#
    .SYNOPSIS
        Delete a custom image from the organization

    .DESCRIPTION
        The Remove-GitHubActionsCustomImageFromOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id} endpoint (Delete a custom image from the organization)

        Delete a custom image from the organization.

        OAuth tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}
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
        Remove-GitHubActionsCustomImageFromOrg -Org 'github' -ImageDefinitionId 1

        Invokes DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/delete-custom-image-from-org
        Category: actions / hosted-runners

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-a-custom-image-from-the-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsCustomImageFromOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsCustomImageFromOrg')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}'
            OperationId = 'actions/delete-custom-image-from-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a custom image from the organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
