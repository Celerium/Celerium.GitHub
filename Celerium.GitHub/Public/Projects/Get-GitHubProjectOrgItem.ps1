function Get-GitHubProjectOrgItem {
<#
    .SYNOPSIS
        Get an item for an organization owned project

    .DESCRIPTION
        The Get-GitHubProjectOrgItem cmdlet invokes the GET method of the /orgs/{org}/projectsV2/{project_number}/items/{item_id} endpoint (Get an item for an organization owned project)

        Get a specific item from an organization-owned project.

        Endpoint: GET /orgs/{org}/projectsV2/{project_number}/items/{item_id}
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

    .PARAMETER Fields
        Limit results to specific fields, by their IDs. If not specified, the title field will be returned.

        Example: fields[]=123&fields[]=456&fields[]=789 or fields=123,456,789

        Query parameter [ fields ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubProjectOrgItem -Org 'github' -ProjectNumber 1 -ItemId 1

        Invokes GET /orgs/{org}/projectsV2/{project_number}/items/{item_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/get-org-item
        Category: projects / items

    .LINK
        https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#get-an-item-for-an-organization-owned-project
        https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectOrgItem.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHProjectOrgItem')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ItemId,

        [object]$Fields,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ProjectNumber = 'project_number'; ItemId = 'item_id' }
        $QueryMap = @{ Fields = 'fields' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/projectsV2/{project_number}/items/{item_id}'
            OperationId = 'projects/get-org-item'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
