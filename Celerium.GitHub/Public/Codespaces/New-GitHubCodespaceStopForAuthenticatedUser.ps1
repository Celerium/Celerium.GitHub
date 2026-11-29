function New-GitHubCodespaceStopForAuthenticatedUser {
<#
    .SYNOPSIS
        Stop a codespace for the authenticated user

    .DESCRIPTION
        The New-GitHubCodespaceStopForAuthenticatedUser cmdlet invokes the POST method of the /user/codespaces/{codespace_name}/stop endpoint (Stop a codespace for the authenticated user)

        Stops a user's codespace.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: POST /user/codespaces/{codespace_name}/stop
        API version: 2026-03-10

    .PARAMETER CodespaceName
        The name of the codespace.

        Path parameter [ codespace_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodespaceStopForAuthenticatedUser -CodespaceName '<codespace_name>'

        Invokes POST /user/codespaces/{codespace_name}/stop

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/stop-for-authenticated-user
        Category: codespaces / codespaces
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#stop-a-codespace-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceStopForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodespaceStopForAuthenticatedUser')]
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
            Method      = 'POST'
            Path        = '/user/codespaces/{codespace_name}/stop'
            OperationId = 'codespaces/stop-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Stop a codespace for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
