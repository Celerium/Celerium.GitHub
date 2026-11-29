function Get-GitHubProjectForUser {
<#
    .SYNOPSIS
        Get project for user

    .DESCRIPTION
        The Get-GitHubProjectForUser cmdlet invokes the GET method of the /users/{username}/projectsV2/{project_number} endpoint (Get project for user)

        Get a specific user-owned project.

        Endpoint: GET /users/{username}/projectsV2/{project_number}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubProjectForUser -Username 'octocat' -ProjectNumber 1

        Invokes GET /users/{username}/projectsV2/{project_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/get-for-user
        Category: projects / projects

    .LINK
        https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#get-project-for-user
        https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHProjectForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; ProjectNumber = 'project_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users/{username}/projectsV2/{project_number}'
            OperationId = 'projects/get-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
