function Get-GitHubCopilotCloudAgentConfiguration {
<#
    .SYNOPSIS
        Get Copilot cloud agent configuration for a repository

    .DESCRIPTION
        The Get-GitHubCopilotCloudAgentConfiguration cmdlet invokes the GET method of the /repos/{owner}/{repo}/copilot/cloud-agent/configuration endpoint (Get Copilot cloud agent configuration for a repository)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Gets the Copilot cloud agent configuration for a repository, including MCP server
        configuration, enabled review tools, Actions workflow approval settings, and firewall
        configuration.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/copilot/cloud-agent/configuration
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotCloudAgentConfiguration -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/copilot/cloud-agent/configuration

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-copilot-cloud-agent-configuration
        Category: copilot / copilot-cloud-agent-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-cloud-agent-management?apiVersion=2026-03-10#get-copilot-cloud-agent-configuration-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCloudAgentConfiguration.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotCloudAgentConfiguration')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/copilot/cloud-agent/configuration'
            OperationId = 'copilot/get-copilot-cloud-agent-configuration'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
