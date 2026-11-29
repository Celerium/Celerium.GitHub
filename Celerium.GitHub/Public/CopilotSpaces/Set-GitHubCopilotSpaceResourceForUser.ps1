function Set-GitHubCopilotSpaceResourceForUser {
<#
    .SYNOPSIS
        Set a resource for a Copilot Space for a user

    .DESCRIPTION
        The Set-GitHubCopilotSpaceResourceForUser cmdlet invokes the PUT method of the /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id} endpoint (Set a resource for a Copilot Space for a user)

        Updates the metadata of a resource in a specific Copilot Space owned by a user.
        The authenticated user must have write permissions on the space.

        OAuth app tokens and personal access tokens (classic) need the 'write:user' scope to use this endpoint.

        Endpoint: PUT /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER SpaceResourceId
        The unique identifier of the resource.

        Path parameter [ space_resource_id ]

    .PARAMETER Metadata
        Updated resource-specific metadata.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotSpaceResourceForUser -Username 'octocat' -SpaceNumber 1 -SpaceResourceId 1

        Invokes PUT /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}

    .EXAMPLE
        Set-GitHubCopilotSpaceResourceForUser -Username 'octocat' -SpaceNumber 1 -SpaceResourceId 1 -Body @{ metadata = @{ key = 'value' } }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/update-resource-for-user
        Category: copilot-spaces / resources
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#set-a-resource-for-a-copilot-space-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Set-GitHubCopilotSpaceResourceForUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotSpaceResourceForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$SpaceResourceId,

        [object]$Metadata,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; SpaceNumber = 'space_number'; SpaceResourceId = 'space_resource_id' }
        $BodyMap = @{ Metadata = 'metadata' }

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
            Method      = 'PUT'
            Path        = '/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}'
            OperationId = 'copilot-spaces/update-resource-for-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set a resource for a Copilot Space for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
