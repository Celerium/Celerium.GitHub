function Get-GitHubClassroomAssignmentsForAClassroom {
<#
    .SYNOPSIS
        Closed - List assignments for a classroom

    .DESCRIPTION
        The Get-GitHubClassroomAssignmentsForAClassroom cmdlet invokes the GET method of the /classrooms/{classroom_id}/assignments endpoint (Closed - List assignments for a classroom)

        [!WARNING]
        Closed notice: This operation is no longer available as of August 28, 2026.
        For more information, see the GitHub Classroom sunset notice (https://gh.io/classroom-sunset).

        Endpoint: GET /classrooms/{classroom_id}/assignments
        API version: 2026-03-10

    .PARAMETER ClassroomId
        The unique identifier of the classroom.

        Path parameter [ classroom_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubClassroomAssignmentsForAClassroom -ClassroomId 1

        Invokes GET /classrooms/{classroom_id}/assignments

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: classroom/list-assignments-for-a-classroom
        Category: classroom / classroom
        Deprecated: this endpoint is deprecated by GitHub
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-assignments-for-a-classroom
        https://celerium.github.io/Celerium.GitHub/site/Classroom/Get-GitHubClassroomAssignmentsForAClassroom.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHClassroomAssignmentsForAClassroom')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$ClassroomId,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /classrooms/{classroom_id}/assignments endpoint is deprecated by GitHub'

        $PathMap = @{ ClassroomId = 'classroom_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/classrooms/{classroom_id}/assignments'
            OperationId = 'classroom/list-assignments-for-a-classroom'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
