function Get-GitHubProjectUserItem {
<#
    .SYNOPSIS
        Get an item for a user owned project

    .DESCRIPTION
        The Get-GitHubProjectUserItem cmdlet invokes the GET method of the /users/{username}/projectsV2/{project_number}/items/{item_id} endpoint (Get an item for a user owned project)

        Get a specific item from a user-owned project.

        Endpoint: GET /users/{username}/projectsV2/{project_number}/items/{item_id}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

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
        Get-GitHubProjectUserItem -Username 'octocat' -ProjectNumber 1 -ItemId 1

        Invokes GET /users/{username}/projectsV2/{project_number}/items/{item_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/get-user-item
        Category: projects / items

    .LINK
        https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#get-an-item-for-a-user-owned-project
        https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectUserItem.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHProjectUserItem')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ItemId,

        [object]$Fields,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; ProjectNumber = 'project_number'; ItemId = 'item_id' }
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
            Path        = '/users/{username}/projectsV2/{project_number}/items/{item_id}'
            OperationId = 'projects/get-user-item'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
