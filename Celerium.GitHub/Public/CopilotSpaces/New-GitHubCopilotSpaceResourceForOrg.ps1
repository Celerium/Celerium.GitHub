function New-GitHubCopilotSpaceResourceForOrg {
<#
    .SYNOPSIS
        Create a resource for an organization Copilot Space

    .DESCRIPTION
        The New-GitHubCopilotSpaceResourceForOrg cmdlet invokes the POST method of the /orgs/{org}/copilot-spaces/{space_number}/resources endpoint (Create a resource for an organization Copilot Space)

        Creates a new resource in a specific Copilot Space owned by an organization.
        The authenticated user must have write permissions on the space.

        The following resource types are supported: 'repository', 'github_file', 'free_text', 'github_issue', 'github_pull_request'.
        The 'uploaded_text_file' and 'media_content' types are not supported via this endpoint.

        For 'github_file' resources, if a resource with the same repository, file path, and SHA already exists, the existing resource is returned with a '200' status.

        OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space, including the resource being created.

        Endpoint: POST /orgs/{org}/copilot-spaces/{space_number}/resources
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER ResourceType
        The type of resource to create.

        Required unless -Body is used

        Body property [ resource_type ]

        Allowed values:
        'repository', 'github_file', 'free_text', 'github_issue', 'github_pull_request'

    .PARAMETER Metadata
        Resource-specific metadata.

        Required unless -Body is used

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCopilotSpaceResourceForOrg -Org 'github' -SpaceNumber 1 -ResourceType 'repository' -Metadata @{ key = 'value' } -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/copilot-spaces/{space_number}/resources

    .EXAMPLE
        New-GitHubCopilotSpaceResourceForOrg -Org 'github' -SpaceNumber 1 -Body @{ resource_type = 'repository' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/create-resource-for-org
        Category: copilot-spaces / resources

    .LINK
        https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#create-a-resource-for-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceResourceForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCopilotSpaceResourceForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('repository', 'github_file', 'free_text', 'github_issue', 'github_pull_request')]
        [string]$ResourceType,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object]$Metadata,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SpaceNumber = 'space_number' }
        $BodyMap = @{ ResourceType = 'resource_type'; Metadata = 'metadata' }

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
            Path        = '/orgs/{org}/copilot-spaces/{space_number}/resources'
            OperationId = 'copilot-spaces/create-resource-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a resource for an organization Copilot Space')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
