function Get-GitHubCopilotTeamCustomizations {
<#
    .SYNOPSIS
        Get Copilot customizations for a team

    .DESCRIPTION
        The Get-GitHubCopilotTeamCustomizations cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug}/copilot/customizations endpoint (Get Copilot customizations for a team)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Gets the GitHub-managed Copilot customizations of a team.

        The authenticated user must be an organization owner or a team maintainer. Teams that keep their
        customizations in a repository return '409'.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' or 'read:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/teams/{team_slug}/copilot/customizations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotTeamCustomizations -Org 'github' -TeamSlug 'justice-league'

        Invokes GET /orgs/{org}/teams/{team_slug}/copilot/customizations

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-copilot-team-customizations
        Category: copilot / copilot-team-customizations
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#get-copilot-customizations-for-a-team
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotTeamCustomizations.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotTeamCustomizations')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/teams/{team_slug}/copilot/customizations'
            OperationId = 'copilot/get-copilot-team-customizations'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
