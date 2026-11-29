function New-GitHubCopilotSpaceAddCollaboratorForOrg {
<#
    .SYNOPSIS
        Add a collaborator to an organization Copilot Space

    .DESCRIPTION
        The New-GitHubCopilotSpaceAddCollaboratorForOrg cmdlet invokes the POST method of the /orgs/{org}/copilot-spaces/{space_number}/collaborators endpoint (Add a collaborator to an organization Copilot Space)

        Adds a collaborator (user or team) to a specific Copilot Space owned by an organization. The authenticated user must have appropriate permissions to manage collaborators.

        Note: When adding users as collaborators, they must already be members of the organization.
        When adding teams as collaborators, they must be defined in the organization.

        OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space.

        Endpoint: POST /orgs/{org}/copilot-spaces/{space_number}/collaborators
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER ActorType
        The type of actor (user or team).

        Required unless -Body is used

        Body property [ actor_type ]

        Allowed values:
        'User', 'Team'

    .PARAMETER ActorIdentifier
        The username (for users) or team slug (for teams). The numeric ID of a user or team is also accepted.

        Required unless -Body is used

        Body property [ actor_identifier ]

    .PARAMETER Role
        The role to grant to the collaborator.

        Required unless -Body is used

        Allowed values:
        'reader', 'writer', 'admin'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCopilotSpaceAddCollaboratorForOrg -Org 'github' -SpaceNumber 1 -ActorType 'User' -ActorIdentifier 'octocat' -Role 'reader' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/copilot-spaces/{space_number}/collaborators

    .EXAMPLE
        New-GitHubCopilotSpaceAddCollaboratorForOrg -Org 'github' -SpaceNumber 1 -Body @{ actor_type = 'User' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/add-collaborator-for-org
        Category: copilot-spaces / collaborators

    .LINK
        https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#add-a-collaborator-to-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceAddCollaboratorForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCopilotSpaceAddCollaboratorForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('User', 'Team')]
        [string]$ActorType,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$ActorIdentifier,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('reader', 'writer', 'admin')]
        [string]$Role,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SpaceNumber = 'space_number' }
        $BodyMap = @{ ActorType = 'actor_type'; ActorIdentifier = 'actor_identifier'; Role = 'role' }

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
            Path        = '/orgs/{org}/copilot-spaces/{space_number}/collaborators'
            OperationId = 'copilot-spaces/add-collaborator-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add a collaborator to an organization Copilot Space')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
