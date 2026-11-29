function Remove-GitHubTeamInOrg {
<#
    .SYNOPSIS
        Delete a team

    .DESCRIPTION
        The Remove-GitHubTeamInOrg cmdlet invokes the DELETE method of the /orgs/{org}/teams/{team_slug} endpoint (Delete a team)

        To delete a team, the authenticated user must be an organization owner or team maintainer.

        If you are an organization owner, deleting a parent team will delete all of its child teams as well.
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'DELETE /organizations/{org_id}/team/{team_id}'.

        Endpoint: DELETE /orgs/{org}/teams/{team_slug}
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
        Remove-GitHubTeamInOrg -Org 'github' -TeamSlug 'justice-league'

        Invokes DELETE /orgs/{org}/teams/{team_slug}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/delete-in-org
        Category: teams / teams

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#delete-a-team
        https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamInOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveTeamInOrg')]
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
            Path        = '/orgs/{org}/teams/{team_slug}'
            OperationId = 'teams/delete-in-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a team')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
