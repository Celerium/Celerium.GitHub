function Remove-GitHubOrganizationSecurityManagerTeam {
<#
    .SYNOPSIS
        Remove a security manager team

    .DESCRIPTION
        The Remove-GitHubOrganizationSecurityManagerTeam cmdlet invokes the DELETE method of the /orgs/{org}/security-managers/teams/{team_slug} endpoint (Remove a security manager team)

        [!WARNING]
        Closing down notice: This operation is closing down and will be removed starting January 1, 2026. Please use the "Organization Roles (https://docs.github.com/rest/orgs/organization-roles)" endpoints instead.

        Endpoint: DELETE /orgs/{org}/security-managers/teams/{team_slug}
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
        Remove-GitHubOrganizationSecurityManagerTeam -Org 'github' -TeamSlug 'justice-league'

        Invokes DELETE /orgs/{org}/security-managers/teams/{team_slug}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/remove-security-manager-team
        Category: orgs / security-managers
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#remove-a-security-manager-team
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationSecurityManagerTeam.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveOrganizationSecurityManagerTeam')]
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

        Write-Warning 'The DELETE /orgs/{org}/security-managers/teams/{team_slug} endpoint is deprecated by GitHub'

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/security-managers/teams/{team_slug}'
            OperationId = 'orgs/remove-security-manager-team'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove a security manager team')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
