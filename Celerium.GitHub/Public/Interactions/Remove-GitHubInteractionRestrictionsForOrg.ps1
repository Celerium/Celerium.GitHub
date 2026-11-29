function Remove-GitHubInteractionRestrictionsForOrg {
<#
    .SYNOPSIS
        Remove interaction restrictions for an organization

    .DESCRIPTION
        The Remove-GitHubInteractionRestrictionsForOrg cmdlet invokes the DELETE method of the /orgs/{org}/interaction-limits endpoint (Remove interaction restrictions for an organization)

        Removes all interaction restrictions from public repositories in the given organization. You must be an organization owner to remove restrictions.

        Endpoint: DELETE /orgs/{org}/interaction-limits
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubInteractionRestrictionsForOrg -Org 'github'

        Invokes DELETE /orgs/{org}/interaction-limits

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/remove-restrictions-for-org
        Category: interactions / orgs

    .LINK
        https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#remove-interaction-restrictions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Remove-GitHubInteractionRestrictionsForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveInteractionRestrictionsForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/interaction-limits'
            OperationId = 'interactions/remove-restrictions-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove interaction restrictions for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
