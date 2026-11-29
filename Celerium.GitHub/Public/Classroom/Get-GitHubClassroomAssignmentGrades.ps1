function Get-GitHubClassroomAssignmentGrades {
<#
    .SYNOPSIS
        Closed - Get assignment grades

    .DESCRIPTION
        The Get-GitHubClassroomAssignmentGrades cmdlet invokes the GET method of the /assignments/{assignment_id}/grades endpoint (Closed - Get assignment grades)

        [!WARNING]
        Closed notice: This operation is no longer available as of August 28, 2026.
        For more information, see the GitHub Classroom sunset notice (https://gh.io/classroom-sunset).

        Endpoint: GET /assignments/{assignment_id}/grades
        API version: 2026-03-10

    .PARAMETER AssignmentId
        The unique identifier of the classroom assignment.

        Path parameter [ assignment_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubClassroomAssignmentGrades -AssignmentId 1

        Invokes GET /assignments/{assignment_id}/grades

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: classroom/get-assignment-grades
        Category: classroom / classroom
        Deprecated: this endpoint is deprecated by GitHub
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---get-assignment-grades
        https://celerium.github.io/Celerium.GitHub/site/Classroom/Get-GitHubClassroomAssignmentGrades.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHClassroomAssignmentGrades')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$AssignmentId,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /assignments/{assignment_id}/grades endpoint is deprecated by GitHub'

        $PathMap = @{ AssignmentId = 'assignment_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/assignments/{assignment_id}/grades'
            OperationId = 'classroom/get-assignment-grades'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
