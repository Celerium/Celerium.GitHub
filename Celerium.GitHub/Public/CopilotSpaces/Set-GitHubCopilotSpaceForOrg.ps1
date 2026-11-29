function Set-GitHubCopilotSpaceForOrg {
<#
    .SYNOPSIS
        Set an organization Copilot Space

    .DESCRIPTION
        The Set-GitHubCopilotSpaceForOrg cmdlet invokes the PUT method of the /orgs/{org}/copilot-spaces/{space_number} endpoint (Set an organization Copilot Space)

        Updates a Copilot Space owned by an organization. The authenticated user must have permissions to update spaces in the organization.

        Organization members with appropriate permissions can update Copilot Spaces owned by their organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space, including any being added or updated.

        Endpoint: PUT /orgs/{org}/copilot-spaces/{space_number}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        The base role that determines default permissions for organization members. Changing this field requires admin permissions.
        - 'no_access': No default access (default)
        - 'reader': Organization members can read the space
        - 'writer': Organization members can read and edit the space
        - 'admin': Organization members have full admin access to the space

        Body property [ base_role ]

        Allowed values:
        'reader', 'writer', 'admin', 'no_access'

    .PARAMETER ResourcesAttributes
        Resources to attach to the space.

        Body property [ resources_attributes ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotSpaceForOrg -Org 'github' -SpaceNumber 1

        Invokes PUT /orgs/{org}/copilot-spaces/{space_number}

    .EXAMPLE
        Set-GitHubCopilotSpaceForOrg -Org 'github' -SpaceNumber 1 -Body @{ name = 'Updated Team Planning Space' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/update-for-org
        Category: copilot-spaces / copilot-spaces

    .LINK
        https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#set-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Set-GitHubCopilotSpaceForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotSpaceForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [string]$Name,

        [string]$Description,

        [string]$GeneralInstructions,

        [ValidateSet('reader', 'writer', 'admin', 'no_access')]
        [string]$BaseRole,

        [object[]]$ResourcesAttributes,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SpaceNumber = 'space_number' }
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
            Path        = '/orgs/{org}/copilot-spaces/{space_number}'
            OperationId = 'copilot-spaces/update-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set an organization Copilot Space')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
