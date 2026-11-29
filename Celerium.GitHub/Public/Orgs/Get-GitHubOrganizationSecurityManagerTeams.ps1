function Get-GitHubOrganizationSecurityManagerTeams {
<#
    .SYNOPSIS
        List security manager teams

    .DESCRIPTION
        The Get-GitHubOrganizationSecurityManagerTeams cmdlet invokes the GET method of the /orgs/{org}/security-managers endpoint (List security manager teams)

        [!WARNING]
        Closing down notice: This operation is closing down and will be removed starting January 1, 2026. Please use the "Organization Roles (https://docs.github.com/rest/orgs/organization-roles)" endpoints instead.

        Endpoint: GET /orgs/{org}/security-managers
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationSecurityManagerTeams -Org 'github'

        Invokes GET /orgs/{org}/security-managers

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-security-manager-teams
        Category: orgs / security-managers
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#list-security-manager-teams
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationSecurityManagerTeams.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationSecurityManagerTeams')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /orgs/{org}/security-managers endpoint is deprecated by GitHub'

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/security-managers'
            OperationId = 'orgs/list-security-manager-teams'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
