function Remove-GitHubCopilotTeamCustomizations {
<#
    .SYNOPSIS
        Delete Copilot customizations for a team

    .DESCRIPTION
        The Remove-GitHubCopilotTeamCustomizations cmdlet invokes the DELETE method of the /orgs/{org}/teams/{team_slug}/copilot/customizations endpoint (Delete Copilot customizations for a team)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Deletes the GitHub-managed Copilot customizations of a team. Deleting customizations that don't exist succeeds.

        The authenticated user must be an organization owner or a team maintainer. Teams that keep their
        customizations in a repository return '409'.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/teams/{team_slug}/copilot/customizations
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
        Remove-GitHubCopilotTeamCustomizations -Org 'github' -TeamSlug 'justice-league'

        Invokes DELETE /orgs/{org}/teams/{team_slug}/copilot/customizations

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/delete-copilot-team-customizations
        Category: copilot / copilot-team-customizations
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#delete-copilot-customizations-for-a-team
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotTeamCustomizations.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCopilotTeamCustomizations')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/teams/{team_slug}/copilot/customizations'
            OperationId = 'copilot/delete-copilot-team-customizations'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete Copilot customizations for a team')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
