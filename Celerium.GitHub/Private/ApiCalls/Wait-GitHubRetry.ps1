function Wait-GitHubRetry {
<#
    .SYNOPSIS
        Waits before a request is retried

    .DESCRIPTION
        The Wait-GitHubRetry function writes a warning explaining why the module is waiting & then sleeps

        It only wraps Start-Sleep so unit tests can mock the wait

    .PARAMETER Seconds
        Number of seconds to wait

    .PARAMETER Reason
        Text added to the warning

    .EXAMPLE
        Wait-GitHubRetry -Seconds 2 -Reason 'GET /zen returned 502'

        Warns & sleeps for 2 seconds

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [double]$Seconds,

        [Parameter(Mandatory = $false)]
        [string]$Reason = 'Retrying'
    )

    begin {}

    process {

        Write-Warning "$Reason. Waiting $([math]::Ceiling($Seconds)) second(s) before trying again"

        if ($Seconds -gt 0) { Start-Sleep -Milliseconds ([int][math]::Ceiling($Seconds * 1000)) }

    }

    end {}

}
