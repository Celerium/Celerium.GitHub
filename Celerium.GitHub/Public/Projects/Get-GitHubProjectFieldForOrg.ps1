function Get-GitHubProjectFieldForOrg {
<#
    .SYNOPSIS
        Get project field for organization

    .DESCRIPTION
        The Get-GitHubProjectFieldForOrg cmdlet invokes the GET method of the /orgs/{org}/projectsV2/{project_number}/fields/{field_id} endpoint (Get project field for organization)

        Get a specific field for an organization-owned project.

        Endpoint: GET /orgs/{org}/projectsV2/{project_number}/fields/{field_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER FieldId
        The unique identifier of the field.

        Path parameter [ field_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubProjectFieldForOrg -Org 'github' -ProjectNumber 1 -FieldId 1

        Invokes GET /orgs/{org}/projectsV2/{project_number}/fields/{field_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/get-field-for-org
        Category: projects / fields

    .LINK
        https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#get-project-field-for-organization
        https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectFieldForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHProjectFieldForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$FieldId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ProjectNumber = 'project_number'; FieldId = 'field_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/projectsV2/{project_number}/fields/{field_id}'
            OperationId = 'projects/get-field-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
