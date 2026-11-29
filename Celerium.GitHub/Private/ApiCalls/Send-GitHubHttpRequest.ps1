function Send-GitHubHttpRequest {
<#
    .SYNOPSIS
        Sends one HTTP request & returns the raw response

    .DESCRIPTION
        The Send-GitHubHttpRequest function is the only place in the module that touches the network. It uses
        one shared System.Net.Http.HttpClient (Windows PowerShell 5.1 & PowerShell 7+) with automatic redirects
        disabled & automatic GZip/Deflate decompression

        The function never throws on an HTTP status code, only on transport failures (DNS, TLS, timeout, ...).
        Invoke-GitHubRequest handles status codes, redirects, retries & pagination

        This function is the mock seam for the unit tests

    .PARAMETER Method
        HTTP method

    .PARAMETER Uri
        Absolute request uri

    .PARAMETER Headers
        Request headers (Accept, User-Agent, Authorization, X-GitHub-Api-Version, ...)

        Added with TryAddWithoutValidation so values are sent exactly as given

    .PARAMETER Body
        Request body bytes

    .PARAMETER ContentType
        Content-Type of the body, set on the content headers

    .PARAMETER TimeoutSeconds
        Time to wait for the complete response

        Defaults to the module TimeoutSeconds setting

    .EXAMPLE
        Send-GitHubHttpRequest -Method GET -Uri 'https://api.github.com/zen' -Headers @{ 'User-Agent' = 'test' }

        Returns a [pscustomobject] with StatusCode, ReasonPhrase, Headers, ContentType & Content (byte[])

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'HEAD')]
        [string]$Method,

        [Parameter(Mandatory = $true)]
        [string]$Uri,

        [Parameter(Mandatory = $false)]
        [hashtable]$Headers = @{},

        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [byte[]]$Body,

        [Parameter(Mandatory = $false)]
        [string]$ContentType,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 86400)]
        [int]$TimeoutSeconds = $Script:GitHubModuleTimeoutSeconds
    )

    begin {

        if (-not $Script:GitHubModuleHttpClient) {

            if ($PSVersionTable.PSEdition -eq 'Desktop') {
                Add-Type -AssemblyName System.Net.Http
                [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor [System.Net.SecurityProtocolType]::Tls12
            }

            $Handler = New-Object -TypeName System.Net.Http.HttpClientHandler
            $Handler.AllowAutoRedirect      = $false
            $Handler.AutomaticDecompression = [System.Net.DecompressionMethods]::GZip -bor [System.Net.DecompressionMethods]::Deflate

            $Client = New-Object -TypeName System.Net.Http.HttpClient -ArgumentList $Handler
            # Timeouts are applied per request with a cancellation token so they follow the module setting
            $Client.Timeout = [System.Threading.Timeout]::InfiniteTimeSpan

            $Script:GitHubModuleHttpClient = $Client
        }

    }

    process {

        $Request            = New-Object -TypeName System.Net.Http.HttpRequestMessage -ArgumentList (New-Object -TypeName System.Net.Http.HttpMethod -ArgumentList $Method), $Uri
        $CancellationSource = New-Object -TypeName System.Threading.CancellationTokenSource -ArgumentList ([timespan]::FromSeconds($TimeoutSeconds))
        $Response           = $null

        try {

            foreach ($Name in $Headers.Keys) {
                $null = $Request.Headers.TryAddWithoutValidation([string]$Name, [string]$Headers[$Name])
            }

            if ($null -ne $Body -and $Body.Length -gt 0) {
                $Request.Content = New-Object -TypeName System.Net.Http.ByteArrayContent -ArgumentList (, $Body)
                if ($ContentType) { $null = $Request.Content.Headers.TryAddWithoutValidation('Content-Type', $ContentType) }
            }
            elseif ($Method -in 'POST', 'PUT', 'PATCH') {
                # Some endpoints require an explicit Content-Length: 0
                $Request.Content = New-Object -TypeName System.Net.Http.ByteArrayContent -ArgumentList (, [byte[]]@())
            }

            try {
                $Response = $Script:GitHubModuleHttpClient.SendAsync($Request, $CancellationSource.Token).GetAwaiter().GetResult()
            }
            catch {
                if ($CancellationSource.IsCancellationRequested) {
                    throw "The request $Method $Uri timed out after $TimeoutSeconds seconds"
                }
                $Inner = $_.Exception
                while ($Inner.InnerException) { $Inner = $Inner.InnerException }
                throw "The request $Method $Uri failed: $($Inner.Message)"
            }

            [byte[]]$Bytes = @()
            if ($Response.Content) {
                try     { $Bytes = $Response.Content.ReadAsByteArrayAsync().GetAwaiter().GetResult() }
                catch   { throw "Failed to read the response of $Method $Uri`: $($_.Exception.Message)" }
            }

            $ResponseHeaders = @{}
            $HeaderSets = @($Response.Headers)
            if ($Response.Content) { $HeaderSets += $Response.Content.Headers }

            foreach ($HeaderSet in $HeaderSets) {
                foreach ($Header in $HeaderSet) {
                    $ResponseHeaders[[string]$Header.Key] = ([string[]]@($Header.Value)) -join ', '
                }
            }

            $ContentTypeValue = $null
            if ($Response.Content -and $Response.Content.Headers.ContentType) { $ContentTypeValue = $Response.Content.Headers.ContentType.ToString() }

            [pscustomobject]@{
                StatusCode      = [int]$Response.StatusCode
                ReasonPhrase    = [string]$Response.ReasonPhrase
                Headers         = $ResponseHeaders
                ContentType     = $ContentTypeValue
                Content         = $Bytes
            }

        }
        finally {
            if ($Response) { $Response.Dispose() }
            $Request.Dispose()
            $CancellationSource.Dispose()
        }

    }

    end {}

}
