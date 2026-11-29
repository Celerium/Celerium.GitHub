function Get-GitHubProjectForOrg {
<#
    .SYNOPSIS
        Get project for organization

    .DESCRIPTION
        The Get-GitHubProjectForOrg cmdlet invokes the GET method of the /orgs/{org}/projectsV2/{project_number} endpoint (Get project for organization)

        Get a specific organization-owned project.

        Endpoint: GET /orgs/{org}/projectsV2/{project_number}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubProjectForOrg -Org 'github' -ProjectNumber 1

        Invokes GET /orgs/{org}/projectsV2/{project_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/get-for-org
        Category: projects / projects

    .LINK
        https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#get-project-for-organization
        https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHProjectForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ProjectNumber = 'project_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/projectsV2/{project_number}'
            OperationId = 'projects/get-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
