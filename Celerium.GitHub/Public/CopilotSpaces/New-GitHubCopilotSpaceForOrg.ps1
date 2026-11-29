function New-GitHubCopilotSpaceForOrg {
<#
    .SYNOPSIS
        Create an organization Copilot Space

    .DESCRIPTION
        The New-GitHubCopilotSpaceForOrg cmdlet invokes the POST method of the /orgs/{org}/copilot-spaces endpoint (Create an organization Copilot Space)

        Creates a new Copilot Space owned by an organization. The authenticated user must have permissions to create spaces in the organization.

        Organization members with appropriate permissions can create Copilot Spaces to be shared within their organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by the submitted resources.

        Endpoint: POST /orgs/{org}/copilot-spaces
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the Copilot Space.

        Required unless -Body is used

    .PARAMETER Description
        A description of the Copilot Space.

    .PARAMETER GeneralInstructions
        General instructions for the Copilot Space.

        Body property [ general_instructions ]

    .PARAMETER BaseRole
        The base role that determines default permissions for organization members.
        - 'no_access': No default access (default)
        - 'reader': Organization members can read the space
        - 'writer': Organization members can read and edit the space
        - 'admin': Organization members have full admin access to the space

        Body property [ base_role ]

        Default value: no_access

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
        New-GitHubCopilotSpaceForOrg -Org 'github' -Name 'Team Planning Space' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/copilot-spaces

    .EXAMPLE
        New-GitHubCopilotSpaceForOrg -Org 'github' -Body @{ name = 'Team Planning Space' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/create-for-org
        Category: copilot-spaces / copilot-spaces

    .LINK
        https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCopilotSpaceForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Description,

        [string]$GeneralInstructions,

        [ValidateSet('reader', 'writer', 'admin', 'no_access')]
        [string]$BaseRole,

        [object[]]$ResourcesAttributes,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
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
            Method      = 'POST'
            Path        = '/orgs/{org}/copilot-spaces'
            OperationId = 'copilot-spaces/create-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an organization Copilot Space')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
