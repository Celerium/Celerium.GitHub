function Remove-GitHubCodespaceForAuthenticatedUser {
<#
    .SYNOPSIS
        Delete a codespace for the authenticated user

    .DESCRIPTION
        The Remove-GitHubCodespaceForAuthenticatedUser cmdlet invokes the DELETE method of the /user/codespaces/{codespace_name} endpoint (Delete a codespace for the authenticated user)

        Deletes a user's codespace.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: DELETE /user/codespaces/{codespace_name}
        API version: 2026-03-10

    .PARAMETER CodespaceName
        The name of the codespace.

        Path parameter [ codespace_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCodespaceForAuthenticatedUser -CodespaceName '<codespace_name>'

        Invokes DELETE /user/codespaces/{codespace_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/delete-for-authenticated-user
        Category: codespaces / codespaces
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#delete-a-codespace-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Remove-GitHubCodespaceForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCodespaceForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$CodespaceName,

        [string]$Accept
    )

    process {

        $PathMap = @{ CodespaceName = 'codespace_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/codespaces/{codespace_name}'
            OperationId = 'codespaces/delete-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a codespace for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
