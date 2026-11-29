function Set-GitHubCopilotSpaceForUser {
<#
    .SYNOPSIS
        Set a Copilot Space for a user

    .DESCRIPTION
        The Set-GitHubCopilotSpaceForUser cmdlet invokes the PUT method of the /users/{username}/copilot-spaces/{space_number} endpoint (Set a Copilot Space for a user)

        Updates a Copilot Space owned by a user. Only the authenticated user can update spaces for their own account.

        Users can update their personal Copilot Spaces.

        OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

        Endpoint: PUT /users/{username}/copilot-spaces/{space_number}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER Name
        The name of the Copilot Space.

    .PARAMETER Description
        A description of the Copilot Space.

    .PARAMETER GeneralInstructions
        General instructions for the Copilot Space.

        Body property [ general_instructions ]

    .PARAMETER BaseRole
        The base role that determines default permissions for the space. Changing this field requires admin permissions.
        - 'no_access': No default access (default)
        - 'reader': Makes the space publicly readable
        Note: User spaces do not support writer or admin base roles.

        Body property [ base_role ]

        Allowed values:
        'reader', 'no_access'

    .PARAMETER ResourcesAttributes
        Resources to attach to the space.

        Body property [ resources_attributes ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotSpaceForUser -Username 'octocat' -SpaceNumber 1

        Invokes PUT /users/{username}/copilot-spaces/{space_number}

    .EXAMPLE
        Set-GitHubCopilotSpaceForUser -Username 'octocat' -SpaceNumber 1 -Body @{ name = 'Updated Development Space' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/update-for-user
        Category: copilot-spaces / copilot-spaces

    .LINK
        https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#set-a-copilot-space-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Set-GitHubCopilotSpaceForUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotSpaceForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [string]$Name,

        [string]$Description,

        [string]$GeneralInstructions,

        [ValidateSet('reader', 'no_access')]
        [string]$BaseRole,

        [object[]]$ResourcesAttributes,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; SpaceNumber = 'space_number' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; GeneralInstructions = 'general_instructions'; BaseRole = 'base_role'; ResourcesAttributes = 'resources_attributes' }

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
            Path        = '/users/{username}/copilot-spaces/{space_number}'
            OperationId = 'copilot-spaces/update-for-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set a Copilot Space for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
