function Test-GitHubApiKey {
<#
    .SYNOPSIS
        Tests the GitHub token

    .DESCRIPTION
        The Test-GitHubApiKey function calls GET /user with the token that would be used for a request (stored key,
        $env:GITHUB_TOKEN, $env:GH_TOKEN) & returns the result

        The function never throws, a failure is returned as an object with Success = $false

        Scopes are only returned for classic personal access tokens

    .EXAMPLE
        Test-GitHubApiKey

        Returns an object with Success, StatusCode, Login, Scopes, RateLimit, TokenSource & Message

    .EXAMPLE
        (Test-GitHubApiKey).Success

        Returns $true when the token is valid

    .NOTES
        Aliases: Get-GHTestApiKey

        GitHub App installation tokens cannot call GET /user & will report a failure with status 403

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Test-GitHubApiKey.html
#>

    [CmdletBinding()]
    [Alias('Get-GHTestApiKey')]
    param ()

    begin {}

    process {

        $Source = (Get-GitHubAuthorizationHeader).Source

        try {

            $Result = Invoke-GitHubRequest -Path '/user' -Raw -OperationId 'users/get-authenticated' -ErrorAction Stop

            $Scopes = @()
            if ($Result.Headers['x-oauth-scopes']) { $Scopes = @(([string]$Result.Headers['x-oauth-scopes']) -split ',\s*' | Where-Object { $_ }) }

            [pscustomobject]@{
                Success     = $true
                StatusCode  = $Result.StatusCode
                Login       = $Result.Content.login
                Scopes      = $Scopes
                RateLimit   = (Get-GitHubLastResponse).RateLimit
                TokenSource = $Source
                Message     = 'The token is valid'
            }

        }
        catch {

            $StatusCode = $null
            if ($_.TargetObject -and $_.TargetObject.PSObject.Properties['StatusCode']) { $StatusCode = $_.TargetObject.StatusCode }

            $LastResponse = Get-GitHubLastResponse

            [pscustomobject]@{
                Success     = $false
                StatusCode  = $StatusCode
                Login       = $null
                Scopes      = @()
                RateLimit   = $(if ($LastResponse) { $LastResponse.RateLimit } else { $null })
                TokenSource = $Source
                Message     = $_.Exception.Message
            }

        }

    }

    end {}

}
