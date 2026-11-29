function Initialize-GitHubModuleSettings {
<#
    .SYNOPSIS
        Changes the in-memory settings of the module

    .DESCRIPTION
        The Initialize-GitHubModuleSettings function changes the settings used by Invoke-GitHubRequest for the
        current session. Only the parameters that are used are changed. Use Export-GitHubModuleSettings to save them

        Defaults
            ApiVersion              2026-03-10
            MaxRetryCount           3
            MaxRateLimitWaitSeconds 300
            TimeoutSeconds          100
            JsonConversionDepth     100
            UserAgent               Celerium.GitHub/<version> (PowerShell <version>; <OS>)

    .PARAMETER ApiVersion
        Value of the X-GitHub-Api-Version header (yyyy-MM-dd)

    .PARAMETER MaxRetryCount
        Number of times a request is retried after a rate limit, a gateway error (GET only) or a transport failure

    .PARAMETER MaxRateLimitWaitSeconds
        Longest time the module waits for a rate limit to reset, a longer wait throws an error with the reset time

    .PARAMETER TimeoutSeconds
        Time to wait for one HTTP response

    .PARAMETER JsonConversionDepth
        Depth used when request bodies are converted to JSON (1 - 100)

    .PARAMETER UserAgent
        User-Agent header value

    .PARAMETER Reset
        Reset every setting above to its default before applying the other parameters

    .EXAMPLE
        Initialize-GitHubModuleSettings -MaxRetryCount 5 -TimeoutSeconds 30

        Changes the retry count & timeout

    .EXAMPLE
        Initialize-GitHubModuleSettings -ApiVersion '2022-11-28'

        Uses an older API version for all requests

    .EXAMPLE
        Initialize-GitHubModuleSettings -Reset

        Resets the settings to the defaults

    .NOTES
        Aliases: Get-GHInitializeModuleSettings

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Initialize-GitHubModuleSettings.html
#>

    [CmdletBinding()]
    [Alias('Get-GHInitializeModuleSettings')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidatePattern('^\d{4}-\d{2}-\d{2}$')]
        [string]$ApiVersion,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 20)]
        [int]$MaxRetryCount,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 86400)]
        [int]$MaxRateLimitWaitSeconds,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 86400)]
        [int]$TimeoutSeconds,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 100)]
        [int]$JsonConversionDepth,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$UserAgent,

        [Parameter(Mandatory = $false)]
        [switch]$Reset
    )

    begin {}

    process {

        if ($Reset) { Initialize-GitHubModuleState -SettingsOnly }

        if ($PSBoundParameters.ContainsKey('ApiVersion'))               { $Script:GitHubModuleApiVersion                = $ApiVersion }
        if ($PSBoundParameters.ContainsKey('MaxRetryCount'))            { $Script:GitHubModuleMaxRetryCount             = $MaxRetryCount }
        if ($PSBoundParameters.ContainsKey('MaxRateLimitWaitSeconds'))  { $Script:GitHubModuleMaxRateLimitWaitSeconds   = $MaxRateLimitWaitSeconds }
        if ($PSBoundParameters.ContainsKey('TimeoutSeconds'))           { $Script:GitHubModuleTimeoutSeconds            = $TimeoutSeconds }
        if ($PSBoundParameters.ContainsKey('JsonConversionDepth'))      { $Script:GitHubModuleJsonConversionDepth       = $JsonConversionDepth }
        if ($PSBoundParameters.ContainsKey('UserAgent'))                { $Script:GitHubModuleUserAgent                 = $UserAgent }

    }

    end {}

}
