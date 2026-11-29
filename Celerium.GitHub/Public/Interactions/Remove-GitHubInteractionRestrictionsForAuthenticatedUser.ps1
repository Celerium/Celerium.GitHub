function Remove-GitHubInteractionRestrictionsForAuthenticatedUser {
<#
    .SYNOPSIS
        Remove interaction restrictions from your public repositories

    .DESCRIPTION
        The Remove-GitHubInteractionRestrictionsForAuthenticatedUser cmdlet invokes the DELETE method of the /user/interaction-limits endpoint (Remove interaction restrictions from your public repositories)

        Removes any interaction restrictions from your public repositories.

        Endpoint: DELETE /user/interaction-limits
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubInteractionRestrictionsForAuthenticatedUser

        Invokes DELETE /user/interaction-limits

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/remove-restrictions-for-authenticated-user
        Category: interactions / user
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#remove-interaction-restrictions-from-your-public-repositories
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Remove-GitHubInteractionRestrictionsForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveInteractionRestrictionsForAuthenticatedUser')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/interaction-limits'
            OperationId = 'interactions/remove-restrictions-for-authenticated-user'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove interaction restrictions from your public repositories')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
