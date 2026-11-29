function Get-GitHubAgentOrgVariable {
<#
    .SYNOPSIS
        Get an organization variable

    .DESCRIPTION
        The Get-GitHubAgentOrgVariable cmdlet invokes the GET method of the /orgs/{org}/agents/variables/{name} endpoint (Get an organization variable)

        Gets a specific agent variable in an organization.

        The authenticated user must have collaborator access to a repository to create, update, or read variables.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint. If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/agents/variables/{name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the variable.

        Path parameter [ name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentOrgVariable -Org 'github' -Name '<name>'

        Invokes GET /orgs/{org}/agents/variables/{name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agents/get-org-variable
        Category: agents / variables

    .LINK
        https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#get-an-organization-variable
        https://celerium.github.io/Celerium.GitHub/site/Agents/Get-GitHubAgentOrgVariable.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentOrgVariable')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Name = 'name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/agents/variables/{name}'
            OperationId = 'agents/get-org-variable'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
