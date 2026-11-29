function New-GitHubProjectDraftItemForAuthenticatedUser {
<#
    .SYNOPSIS
        Create draft item for user owned project

    .DESCRIPTION
        The New-GitHubProjectDraftItemForAuthenticatedUser cmdlet invokes the POST method of the /user/{user_id}/projectsV2/{project_number}/drafts endpoint (Create draft item for user owned project)

        Create draft issue item for the specified user owned project.

        Endpoint: POST /user/{user_id}/projectsV2/{project_number}/drafts
        API version: 2026-03-10

    .PARAMETER UserId
        The unique identifier of the user.

        Path parameter [ user_id ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER Title
        The title of the draft issue item to create in the project.

        Required unless -Body is used

    .PARAMETER BodyText
        The body content of the draft issue item to create in the project.

        Body property [ body ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        Details of the draft item to create in the project.

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubProjectDraftItemForAuthenticatedUser -UserId '<user_id>' -ProjectNumber 1 -Title 'Sample Draft Issue Title' -Body @{ key = 'value' }

        Invokes POST /user/{user_id}/projectsV2/{project_number}/drafts

    .EXAMPLE
        New-GitHubProjectDraftItemForAuthenticatedUser -UserId '<user_id>' -ProjectNumber 1 -Body @{ title = 'Sample Draft Issue Title' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/create-draft-item-for-authenticated-user
        Category: projects / drafts

    .LINK
        https://docs.github.com/rest/projects/drafts?apiVersion=2026-03-10#create-draft-item-for-user-owned-project
        https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectDraftItemForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewProjectDraftItemForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$UserId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Title,

        [string]$BodyText,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ UserId = 'user_id'; ProjectNumber = 'project_number' }
        $BodyMap = @{ Title = 'title'; BodyText = 'body' }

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
            Path        = '/user/{user_id}/projectsV2/{project_number}/drafts'
            OperationId = 'projects/create-draft-item-for-authenticated-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create draft item for user owned project')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
