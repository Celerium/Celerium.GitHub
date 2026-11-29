function Get-GitHubProjectFieldForUser {
<#
    .SYNOPSIS
        Get project field for user

    .DESCRIPTION
        The Get-GitHubProjectFieldForUser cmdlet invokes the GET method of the /users/{username}/projectsV2/{project_number}/fields/{field_id} endpoint (Get project field for user)

        Get a specific field for a user-owned project.

        Endpoint: GET /users/{username}/projectsV2/{project_number}/fields/{field_id}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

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
        Get-GitHubProjectFieldForUser -Username 'octocat' -ProjectNumber 1 -FieldId 1

        Invokes GET /users/{username}/projectsV2/{project_number}/fields/{field_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/get-field-for-user
        Category: projects / fields

    .LINK
        https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#get-project-field-for-user
        https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectFieldForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHProjectFieldForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$FieldId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; ProjectNumber = 'project_number'; FieldId = 'field_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users/{username}/projectsV2/{project_number}/fields/{field_id}'
            OperationId = 'projects/get-field-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
