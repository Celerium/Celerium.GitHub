function Set-GitHubCopilotSpaceResourceForOrg {
<#
    .SYNOPSIS
        Set a resource for an organization Copilot Space

    .DESCRIPTION
        The Set-GitHubCopilotSpaceResourceForOrg cmdlet invokes the PUT method of the /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id} endpoint (Set a resource for an organization Copilot Space)

        Updates the metadata of a resource in a specific Copilot Space owned by an organization.
        The authenticated user must have write permissions on the space.

        OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space, including the resource being updated.

        Endpoint: PUT /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        Set-GitHubCopilotSpaceResourceForOrg -Org 'github' -SpaceNumber 1 -SpaceResourceId 1

        Invokes PUT /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}

    .EXAMPLE
        Set-GitHubCopilotSpaceResourceForOrg -Org 'github' -SpaceNumber 1 -SpaceResourceId 1 -Body @{ metadata = @{ key = 'value' } }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/update-resource-for-org
        Category: copilot-spaces / resources

    .LINK
        https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#set-a-resource-for-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Set-GitHubCopilotSpaceResourceForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotSpaceResourceForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$SpaceResourceId,

        [object]$Metadata,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SpaceNumber = 'space_number'; SpaceResourceId = 'space_resource_id' }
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
            Path        = '/orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}'
            OperationId = 'copilot-spaces/update-resource-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set a resource for an organization Copilot Space')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
