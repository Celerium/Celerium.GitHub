function Update-GitHubLastResponse {
<#
    .SYNOPSIS
        Stores the metadata of the last HTTP response

    .DESCRIPTION
        The Update-GitHubLastResponse function records StatusCode, Method, Uri, RequestId, Headers & the
        x-ratelimit-* values of a response in the module so Get-GitHubLastResponse can return them

    .PARAMETER Response
        The object returned by Send-GitHubHttpRequest

    .PARAMETER Method
        HTTP method of the request

    .PARAMETER Uri
        Uri of the request

    .EXAMPLE
        Update-GitHubLastResponse -Response $Response -Method GET -Uri 'https://api.github.com/zen'

        Updates the module state

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'Only updates the in-memory module variable that holds the last response, it does not change the state of the system')]
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [psobject]$Response,

        [Parameter(Mandatory = $true)]
        [string]$Method,

        [Parameter(Mandatory = $true)]
        [string]$Uri
    )

    begin {}

    process {

        $Headers = @{}
        if ($Response.Headers) { foreach ($Key in $Response.Headers.Keys) { $Headers[$Key] = $Response.Headers[$Key] } }

        $ToNumber = {
            param($Value)
            $Number = 0L
            if ($null -ne $Value -and [long]::TryParse([string]$Value, [ref]$Number)) { return $Number }
            return $null
        }

        $Reset = $null
        $ResetSeconds = & $ToNumber $Headers['x-ratelimit-reset']
        if ($null -ne $ResetSeconds) { $Reset = [System.DateTimeOffset]::FromUnixTimeSeconds($ResetSeconds).UtcDateTime }

        $Script:GitHubModuleLastResponse = [pscustomobject]@{
            StatusCode  = [int]$Response.StatusCode
            Method      = $Method
            Uri         = $Uri
            RequestId   = $Headers['x-github-request-id']
            Timestamp   = [datetime]::UtcNow
            Headers     = $Headers
            RateLimit   = [pscustomobject]@{
                Limit       = & $ToNumber $Headers['x-ratelimit-limit']
                Remaining   = & $ToNumber $Headers['x-ratelimit-remaining']
                Used        = & $ToNumber $Headers['x-ratelimit-used']
                Reset       = $Reset
                Resource    = $Headers['x-ratelimit-resource']
            }
        }

    }

    end {}

}
