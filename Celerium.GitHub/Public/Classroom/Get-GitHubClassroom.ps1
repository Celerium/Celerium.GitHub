function Get-GitHubClassroom {
<#
    .SYNOPSIS
        Closed - List classrooms

    .DESCRIPTION
        The Get-GitHubClassroom cmdlet invokes the GET method of the /classrooms endpoint (Closed - List classrooms)

        [!WARNING]
        Closed notice: This operation is no longer available as of August 28, 2026.
        For more information, see the GitHub Classroom sunset notice (https://gh.io/classroom-sunset).

        Endpoint: GET /classrooms
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubClassroom

        Invokes GET /classrooms

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: classroom/list-classrooms
        Category: classroom / classroom
        Deprecated: this endpoint is deprecated by GitHub
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-classrooms
        https://celerium.github.io/Celerium.GitHub/site/Classroom/Get-GitHubClassroom.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHClassroom')]
    param (
        [string]$Accept
    )

    process {

        Write-Warning 'The GET /classrooms endpoint is deprecated by GitHub'

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/classrooms'
            OperationId = 'classroom/list-classrooms'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
