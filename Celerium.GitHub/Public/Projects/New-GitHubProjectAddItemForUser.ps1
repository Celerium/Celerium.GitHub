function New-GitHubProjectAddItemForUser {
<#
    .SYNOPSIS
        Add item to user owned project

    .DESCRIPTION
        The New-GitHubProjectAddItemForUser cmdlet invokes the POST method of the /users/{username}/projectsV2/{project_number}/items endpoint (Add item to user owned project)

        Add an issue or pull request item to the specified user owned project.

        Endpoint: POST /users/{username}/projectsV2/{project_number}/items
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER Type
        The type of item to add to the project. Must be either Issue or PullRequest.

        Allowed values:
        'Issue', 'PullRequest'

    .PARAMETER Id
        The unique identifier of the issue or pull request to add to the project.

    .PARAMETER Owner
        The repository owner login.

    .PARAMETER Repo
        The repository name.

    .PARAMETER Number
        The issue or pull request number.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        Details of the item to add to the project. You can specify either the unique ID or the repository owner, name, and issue/PR number.

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubProjectAddItemForUser -Username 'octocat' -ProjectNumber 1

        Invokes POST /users/{username}/projectsV2/{project_number}/items

    .EXAMPLE
        New-GitHubProjectAddItemForUser -Username 'octocat' -ProjectNumber 1 -Body @{ type = 'Issue' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/add-item-for-user
        Category: projects / items

    .LINK
        https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#add-item-to-user-owned-project
        https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectAddItemForUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewProjectAddItemForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [ValidateSet('Issue', 'PullRequest')]
        [string]$Type,

        [long]$Id,

        [string]$Owner,

        [string]$Repo,

        [long]$Number,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; ProjectNumber = 'project_number' }
        $BodyMap = @{ Type = 'type'; Id = 'id'; Owner = 'owner'; Repo = 'repo'; Number = 'number' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            elseif ($null -ne $RequestBody) { throw 'The -Body value must be a hashtable or object when it is combined with other body parameters' }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/users/{username}/projectsV2/{project_number}/items'
            OperationId = 'projects/add-item-for-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add item to user owned project')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
