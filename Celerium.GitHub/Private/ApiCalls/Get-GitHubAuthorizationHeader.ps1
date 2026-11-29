function Get-GitHubAuthorizationHeader {
<#
    .SYNOPSIS
        Resolves the API token used for a request

    .DESCRIPTION
        The Get-GitHubAuthorizationHeader function finds the token to authenticate with, in this order

            1. the key stored with Add-GitHubApiKey
            2. $env:GITHUB_TOKEN
            3. $env:GH_TOKEN
            4. anonymous (no Authorization header)

        The source is returned so it can be written to the verbose stream, the token itself is never logged

    .EXAMPLE
        (Get-GitHubAuthorizationHeader).Source

        Returns Stored, GITHUB_TOKEN, GH_TOKEN or Anonymous

    .NOTES
        Private function

        Returns [pscustomobject] with Source & Authorization ('Bearer <token>' or $null)

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [CmdletBinding()]
    param ()

    begin {}

    process {

        $Token  = $null
        $Source = 'Anonymous'

        if ($Script:GitHubModuleApiKey) {
            $Pointer = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($Script:GitHubModuleApiKey)
            try     { $Token = [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($Pointer) }
            finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($Pointer) }
            if ($Token) { $Source = 'Stored' }
        }

        if (-not $Token -and $env:GITHUB_TOKEN) { $Token = $env:GITHUB_TOKEN; $Source = 'GITHUB_TOKEN' }
        if (-not $Token -and $env:GH_TOKEN)     { $Token = $env:GH_TOKEN;     $Source = 'GH_TOKEN' }

        [pscustomobject]@{
            Source          = $Source
            Authorization   = $(if ($Token) { "Bearer $Token" } else { $null })
        }

    }

    end {}

}
