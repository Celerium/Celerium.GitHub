function Remove-GitHubProjectItemForOrg {
<#
    .SYNOPSIS
        Delete project item for organization

    .DESCRIPTION
        The Remove-GitHubProjectItemForOrg cmdlet invokes the DELETE method of the /orgs/{org}/projectsV2/{project_number}/items/{item_id} endpoint (Delete project item for organization)

        Delete a specific item from an organization-owned project.

        Endpoint: DELETE /orgs/{org}/projectsV2/{project_number}/items/{item_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER ItemId
        The unique identifier of the project item.

        Path parameter [ item_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubProjectItemForOrg -Org 'github' -ProjectNumber 1 -ItemId 1

        Invokes DELETE /orgs/{org}/projectsV2/{project_number}/items/{item_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/delete-item-for-org
        Category: projects / items

    .LINK
        https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#delete-project-item-for-organization
        https://celerium.github.io/Celerium.GitHub/site/Projects/Remove-GitHubProjectItemForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveProjectItemForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ItemId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ProjectNumber = 'project_number'; ItemId = 'item_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/projectsV2/{project_number}/items/{item_id}'
            OperationId = 'projects/delete-item-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete project item for organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
