function New-GitHubProjectViewForUser {
<#
    .SYNOPSIS
        Create a view for a user-owned project

    .DESCRIPTION
        The New-GitHubProjectViewForUser cmdlet invokes the POST method of the /users/{user_id}/projectsV2/{project_number}/views endpoint (Create a view for a user-owned project)

        Create a new view in a user-owned project. Views allow you to customize how items in a project are displayed and filtered.

        Endpoint: POST /users/{user_id}/projectsV2/{project_number}/views
        API version: 2026-03-10

    .PARAMETER UserId
        The unique identifier of the user.

        Path parameter [ user_id ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER Name
        The name of the view.

        Required unless -Body is used

    .PARAMETER Layout
        The layout of the view.

        Required unless -Body is used

        Allowed values:
        'table', 'board', 'roadmap'

    .PARAMETER Filter
        The filter query for the view. See Filtering projects (https://docs.github.com/issues/planning-and-tracking-with-projects/customizing-views-in-your-project/filtering-projects) for more information.

    .PARAMETER VisibleFields
        'visible_fields' is not applicable to 'roadmap' layout views.
        For 'table' and 'board' layouts, this represents the field IDs that should be visible in the view. If not provided, the default visible fields will be used.

        Body property [ visible_fields ]

    .PARAMETER SortBy
        Sorting configuration for the view. Each element is a two-element array of '[field_id, direction]' where 'direction' is '"asc"' or '"desc"'. Supports multiple sort criteria applied in order.

        Body property [ sort_by ]

    .PARAMETER GroupBy
        The field IDs to group items by (horizontal grouping). Supports a single field. The field must support grouping; fields such as 'Title', 'Reviewers', 'Linked pull requests', 'Sub-issues progress', 'Tracked by', and 'Tracks' cannot be grouped on.

        Body property [ group_by ]

    .PARAMETER VerticalGroupBy
        The field IDs to use as columns in 'board' layout (vertical grouping). Supports a single field. The field must support grouping; fields such as 'Title', 'Reviewers', 'Linked pull requests', 'Sub-issues progress', 'Tracked by', and 'Tracks' cannot be grouped on.

        Body property [ vertical_group_by ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubProjectViewForUser -UserId '<user_id>' -ProjectNumber 1 -Name 'All Issues' -Layout 'table' -Body @{ key = 'value' }

        Invokes POST /users/{user_id}/projectsV2/{project_number}/views

    .EXAMPLE
        New-GitHubProjectViewForUser -UserId '<user_id>' -ProjectNumber 1 -Body @{ name = 'All Issues' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/create-view-for-user
        Category: projects / views
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/projects/views?apiVersion=2026-03-10#create-a-view-for-a-user-owned-project
        https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectViewForUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewProjectViewForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$UserId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('table', 'board', 'roadmap')]
        [string]$Layout,

        [string]$Filter,

        [long[]]$VisibleFields,

        [object[]]$SortBy,

        [long[]]$GroupBy,

        [long[]]$VerticalGroupBy,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ UserId = 'user_id'; ProjectNumber = 'project_number' }
        $BodyMap = @{ Name = 'name'; Layout = 'layout'; Filter = 'filter'; VisibleFields = 'visible_fields'; SortBy = 'sort_by'; GroupBy = 'group_by'; VerticalGroupBy = 'vertical_group_by' }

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
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/users/{user_id}/projectsV2/{project_number}/views'
            OperationId = 'projects/create-view-for-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a view for a user-owned project')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
