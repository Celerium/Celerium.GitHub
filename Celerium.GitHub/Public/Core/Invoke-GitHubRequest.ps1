function Invoke-GitHubRequest {
<#
    .SYNOPSIS
        Sends a request to the GitHub REST API

    .DESCRIPTION
        The Invoke-GitHubRequest function is the single request engine behind every Celerium.GitHub command. It can
        also be used directly to call any endpoint, including ones that are newer than the module

        Features
        - Path templates ('/repos/{owner}/{repo}') are resolved from -PathParameters with per segment escaping
        - Query strings are built from -Query (arrays, booleans & dates are formatted for GitHub)
        - Request bodies: hashtable / object / array -> JSON, string -> sent as is, byte[] & -InFile -> sent raw
        - Headers: Accept, X-GitHub-Api-Version, User-Agent & Authorization (Bearer) are always handled
        - Authentication token order: key stored with Add-GitHubApiKey, $env:GITHUB_TOKEN, $env:GH_TOKEN, anonymous.
          The token is only sent to the configured API / upload hosts
        - Redirects (301, 302, 303, 307, 308) are followed (maximum 5)
        - Pagination: -AllResults follows the Link rel="next" header (same host only)
        - Rate limits: primary (x-ratelimit-remaining = 0) & secondary (retry-after) limits wait & retry when
          the wait is <= MaxRateLimitWaitSeconds, otherwise a LimitsExceeded error with the reset time is thrown.
          GET requests are retried on 500, 502, 503, 504 & transport failures with exponential backoff.
          The number of retries is MaxRetryCount
        - Errors: non-success responses are thrown as terminating errors (ErrorId GitHubApi.<code>) with the GitHub
          message, documentation url & errors[] details. The error TargetObject has StatusCode, Method, Uri,
          Message, DocumentationUrl, Errors & RequestId

        Output
        - JSON array: every element is written to the pipeline (an empty array writes nothing)
        - JSON object: written once
        - 204 or an empty body: nothing
        - text, diff, patch & sha media types: a string
        - anything else: a [byte[]]
        - -AllResults: items of every page are streamed. Wrapped responses stream the -PaginationProperty items
          (fallback: the only array property of the response, otherwise the page object)
        - Without -AllResults a wrapped response is returned unchanged

    .PARAMETER Method
        HTTP method

        Defaults to GET

    .PARAMETER Path
        Path template such as '/repos/{owner}/{repo}', or an absolute https url

    .PARAMETER PathParameters
        Hashtable of values for the {placeholders} in -Path, keys use the API names (owner, repo, ...)

    .PARAMETER Query
        Hashtable of query parameters, keys use the API names (per_page). $null values are skipped

    .PARAMETER CommaSeparatedQuery
        Names of -Query keys whose array values are sent comma separated (key=a,b) instead of repeated

    .PARAMETER Body
        Request body. Hashtables, objects & arrays are sent as JSON, a string is sent as is & a [byte[]] is sent raw

    .PARAMETER InFile
        Path of a file whose bytes are sent as the body (release asset uploads)

        Without -ContentType the content type is application/octet-stream

    .PARAMETER ContentType
        Content-Type of the body

        Defaults to application/json; charset=utf-8 (application/octet-stream for -InFile & [byte[]] bodies)

    .PARAMETER Accept
        Accept header value

        Defaults to application/vnd.github+json

    .PARAMETER Headers
        Extra request headers. The Authorization header cannot be overridden

    .PARAMETER UseUploadUri
        Send the request to the upload uri (uploads.github.com) instead of the base uri

    .PARAMETER AllResults
        Follow Link rel="next" headers & return the results of every page

    .PARAMETER PaginationProperty
        Name of the array property that holds the items in wrapped list responses (for example 'workflow_runs')

    .PARAMETER StatusCodeAsBoolean
        Return $true for a 2xx response & $false for a 404 response, other errors are still thrown

    .PARAMETER OutFile
        Write the response bytes to this file & return the FileInfo object

    .PARAMETER Raw
        Return one [pscustomobject] per page with StatusCode, Headers, Content & Uri instead of the content

    .PARAMETER OperationId
        OpenAPI operationId, used in verbose & error text

    .EXAMPLE
        Invoke-GitHubRequest -Path '/repos/{owner}/{repo}' -PathParameters @{ owner = 'octocat'; repo = 'Hello-World' }

        Gets one repository

    .EXAMPLE
        Invoke-GitHubRequest -Path '/repos/{owner}/{repo}/issues' -PathParameters @{ owner = 'octocat'; repo = 'Hello-World' } -Query @{ state = 'open'; per_page = 100 } -AllResults

        Streams every open issue of a repository

    .EXAMPLE
        Invoke-GitHubRequest -Method POST -Path '/repos/{owner}/{repo}/issues' -PathParameters @{ owner = 'octocat'; repo = 'Hello-World' } -Body @{ title = 'Bug'; labels = @('bug') }

        Creates an issue

    .EXAMPLE
        Invoke-GitHubRequest -Path '/user/starred/{owner}/{repo}' -PathParameters @{ owner = 'octocat'; repo = 'Hello-World' } -StatusCodeAsBoolean

        Returns $true when the repository is starred & $false when it is not

    .NOTES
        Every generated Celerium.GitHub command calls this function

        Use Get-GitHubLastResponse to read the status code & rate limit of the last request

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Invoke-GitHubRequest.html
#>

    [CmdletBinding()]
    [Alias('Get-GHInvokeRequest')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE')]
        [string]$Method = 'GET',

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Path,

        [Parameter(Mandatory = $false)]
        [hashtable]$PathParameters = @{},

        [Parameter(Mandatory = $false)]
        [hashtable]$Query,

        [Parameter(Mandatory = $false)]
        [string[]]$CommaSeparatedQuery = @(),

        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [object]$Body,

        [Parameter(Mandatory = $false)]
        [string]$InFile,

        [Parameter(Mandatory = $false)]
        [string]$ContentType,

        [Parameter(Mandatory = $false)]
        [string]$Accept = 'application/vnd.github+json',

        [Parameter(Mandatory = $false)]
        [hashtable]$Headers = @{},

        [Parameter(Mandatory = $false)]
        [switch]$UseUploadUri,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [string]$PaginationProperty,

        [Parameter(Mandatory = $false)]
        [switch]$StatusCodeAsBoolean,

        [Parameter(Mandatory = $false)]
        [string]$OutFile,

        [Parameter(Mandatory = $false)]
        [switch]$Raw,

        [Parameter(Mandatory = $false)]
        [string]$OperationId
    )

    begin {}

    process {

        if ($PSBoundParameters.ContainsKey('InFile') -and $null -ne $Body) {
            throw 'Use either -Body or -InFile, not both'
        }

        #Region [ Uri ]

        if ($Path -match '^[a-zA-Z][a-zA-Z0-9+.-]*://') {
            if ($Path -notmatch '^https://') { throw "Only https urls are supported, [ $Path ] is not allowed" }
            $ResolvedPath   = if ($PathParameters -and $PathParameters.Count -gt 0) { Resolve-GitHubRequestPath -Path $Path -PathParameters $PathParameters } else { $Path }
            $RequestUri     = $ResolvedPath
        }
        else {
            $ResolvedPath   = Resolve-GitHubRequestPath -Path $Path -PathParameters $PathParameters
            $BaseUri        = if ($UseUploadUri) { $Script:GitHubModuleUploadUri } else { $Script:GitHubModuleBaseUri }
            $RequestUri     = $BaseUri.TrimEnd('/') + '/' + $ResolvedPath.TrimStart('/')
        }

        $QueryString = ConvertTo-GitHubQueryString -Query $Query -CommaSeparatedParameter $CommaSeparatedQuery
        if ($QueryString) {
            $Separator   = if ($RequestUri.Contains('?')) { '&' } else { '?' }
            $RequestUri  = "$RequestUri$Separator$QueryString"
        }

        #EndRegion [ Uri ]

        #Region [ Body ]

        $BodyBytes          = $null
        $BodyContentType    = $null

        if ($PSBoundParameters.ContainsKey('InFile')) {
            $InFilePath = $PSCmdlet.GetUnresolvedProviderPathFromPSPath($InFile)
            if (-not (Test-Path -Path $InFilePath -PathType Leaf)) { throw "The file [ $InFile ] was not found" }
            $BodyBytes          = [System.IO.File]::ReadAllBytes($InFilePath)
            $BodyContentType    = if ($ContentType) { $ContentType } else { 'application/octet-stream' }
        }
        elseif ($null -ne $Body) {
            if ($Body -is [byte[]]) {
                $BodyBytes          = $Body
                $BodyContentType    = if ($ContentType) { $ContentType } else { 'application/octet-stream' }
            }
            else {
                if ($Body -is [string]) { $BodyText = $Body }
                else { $BodyText = ConvertTo-Json -InputObject $Body -Depth $Script:GitHubModuleJsonConversionDepth -Compress }
                $BodyBytes          = (New-Object -TypeName System.Text.UTF8Encoding -ArgumentList $false).GetBytes($BodyText)
                $BodyContentType    = if ($ContentType) { $ContentType } else { 'application/json; charset=utf-8' }
            }
        }

        #EndRegion [ Body ]

        #Region [ Headers & authentication ]

        $BaseHeaders = @{
            'Accept'                = $Accept
            'X-GitHub-Api-Version'  = $Script:GitHubModuleApiVersion
            'User-Agent'            = $Script:GitHubModuleUserAgent
        }
        foreach ($Name in $Headers.Keys) {
            if ([string]$Name -ne 'Authorization') { $BaseHeaders[[string]$Name] = [string]$Headers[$Name] }
        }

        $Authentication = Get-GitHubAuthorizationHeader
        Write-Verbose "Authentication source: $($Authentication.Source)"

        # The token is only ever sent to the configured API & upload hosts
        $TrustedHosts = @(([System.Uri]$Script:GitHubModuleBaseUri).Host, ([System.Uri]$Script:GitHubModuleUploadUri).Host)
        $OriginHost   = ([System.Uri]$RequestUri).Host

        #EndRegion [ Headers & authentication ]

        $OperationLabel     = if ($OperationId) { "[$OperationId] " } else { '' }
        $MaxRetries         = [int]$Script:GitHubModuleMaxRetryCount
        $MaxWait            = [int]$Script:GitHubModuleMaxRateLimitWaitSeconds

        $CurrentUri         = $RequestUri
        $CurrentMethod      = $Method
        $CurrentBody        = $BodyBytes
        $CurrentContentType = $BodyContentType

        do {

            $Retries    = 0
            $Redirects  = 0
            $Response   = $null
            $NextUri    = $null

            while ($true) {

                $SendHeaders = @{}
                foreach ($Name in $BaseHeaders.Keys) { $SendHeaders[$Name] = $BaseHeaders[$Name] }
                if ($Authentication.Authorization -and ($TrustedHosts -contains ([System.Uri]$CurrentUri).Host)) {
                    $SendHeaders['Authorization'] = $Authentication.Authorization
                }

                Write-Verbose "$OperationLabel$CurrentMethod $CurrentUri"
                $DebugHeaders = @($SendHeaders.Keys | Sort-Object | ForEach-Object { $Value = if ($_ -eq 'Authorization') { '[REDACTED]' } else { $SendHeaders[$_] }; "$_`: $Value" })
                Write-Debug "Headers: $($DebugHeaders -join '; ')"

                $SendParameters = @{
                    Method          = $CurrentMethod
                    Uri             = $CurrentUri
                    Headers         = $SendHeaders
                    TimeoutSeconds  = $Script:GitHubModuleTimeoutSeconds
                }
                if ($null -ne $CurrentBody) {
                    $SendParameters['Body'] = $CurrentBody
                    if ($CurrentContentType) { $SendParameters['ContentType'] = $CurrentContentType }
                }

                try {
                    $Response = Send-GitHubHttpRequest @SendParameters
                }
                catch {
                    $TransportError = $_
                    if ($CurrentMethod -eq 'GET' -and $Retries -lt $MaxRetries) {
                        $Retries++
                        Wait-GitHubRetry -Seconds ([math]::Min([math]::Pow(2, $Retries), 60)) -Reason "$OperationLabel$CurrentMethod $CurrentUri failed ($($TransportError.Exception.Message))"
                        continue
                    }
                    $TargetObject = [pscustomobject]@{ Method = $CurrentMethod; Uri = $CurrentUri }
                    $TransportRecord = New-Object -TypeName System.Management.Automation.ErrorRecord -ArgumentList $TransportError.Exception, 'GitHubApi.TransportFailure', ([System.Management.Automation.ErrorCategory]::ConnectionError), $TargetObject
                    $PSCmdlet.ThrowTerminatingError($TransportRecord)
                }

                Update-GitHubLastResponse -Response $Response -Method $CurrentMethod -Uri $CurrentUri

                $Code = [int]$Response.StatusCode

                #Region [ Redirects ]

                if ($Code -in 301, 302, 303, 307, 308 -and $Response.Headers -and $Response.Headers['location']) {

                    $Redirects++
                    if ($Redirects -gt 5) {
                        $PSCmdlet.ThrowTerminatingError((New-GitHubErrorRecord -Response $Response -Method $CurrentMethod -Uri $CurrentUri -OperationId $OperationId -AdditionalMessage 'Too many redirects (maximum 5)'))
                    }

                    $Location = [System.Uri]::new([System.Uri]$CurrentUri, [string]$Response.Headers['location'])
                    if ($Location.Scheme -ne 'https') {
                        $PSCmdlet.ThrowTerminatingError((New-GitHubErrorRecord -Response $Response -Method $CurrentMethod -Uri $CurrentUri -OperationId $OperationId -AdditionalMessage "Refusing to follow a redirect to [ $($Location.AbsoluteUri) ] because it is not https"))
                    }

                    if ($Code -eq 303 -or ($Code -in 301, 302 -and $CurrentMethod -ne 'GET')) {
                        $CurrentMethod      = 'GET'
                        $CurrentBody        = $null
                        $CurrentContentType = $null
                    }

                    $CurrentUri = $Location.AbsoluteUri
                    continue

                }

                #EndRegion [ Redirects ]

                if ($Code -ge 200 -and $Code -lt 300) { break }

                if ($StatusCodeAsBoolean -and $Code -eq 404) { break }

                #Region [ Rate limits & retries ]

                $RateLimited    = $false
                $RateLimitText  = $null

                if ($Code -in 403, 429) {

                    $WaitSeconds    = $null
                    $RetryAfter     = 0.0
                    $Remaining      = $Response.Headers['x-ratelimit-remaining']
                    $ResetEpoch     = 0L
                    $BodyMessage    = if ($Response.Content -and $Response.Content.Length -lt 20000) { [System.Text.Encoding]::UTF8.GetString($Response.Content) } else { '' }
                    $ResetTime      = $null

                    if ($Response.Headers['retry-after'] -and [double]::TryParse([string]$Response.Headers['retry-after'], [System.Globalization.NumberStyles]::Float, [System.Globalization.CultureInfo]::InvariantCulture, [ref]$RetryAfter)) {
                        $WaitSeconds    = $RetryAfter
                        $RateLimitText  = "Secondary rate limit (retry-after $RetryAfter seconds)"
                    }
                    elseif ($null -ne $Remaining -and [string]$Remaining -eq '0' -and [long]::TryParse([string]$Response.Headers['x-ratelimit-reset'], [ref]$ResetEpoch)) {
                        $ResetTime      = [System.DateTimeOffset]::FromUnixTimeSeconds($ResetEpoch).UtcDateTime
                        $WaitSeconds    = [math]::Max(1, $ResetEpoch - [System.DateTimeOffset]::UtcNow.ToUnixTimeSeconds() + 1)
                        $RateLimitText  = "Primary rate limit reached, it resets at $($ResetTime.ToString('yyyy-MM-dd HH:mm:ss')) UTC"
                    }
                    elseif ($Code -eq 429 -or $BodyMessage -match 'secondary rate limit') {
                        $WaitSeconds    = 60
                        $RateLimitText  = 'Secondary rate limit (no retry-after header)'
                    }

                    if ($null -ne $WaitSeconds) {

                        $RateLimited = $true

                        if ($WaitSeconds -gt $MaxWait) {
                            $LimitMessage = "$RateLimitText. The wait of $([math]::Ceiling($WaitSeconds)) seconds is longer than the MaxRateLimitWaitSeconds setting ($MaxWait)"
                            $PSCmdlet.ThrowTerminatingError((New-GitHubErrorRecord -Response $Response -Method $CurrentMethod -Uri $CurrentUri -OperationId $OperationId -Category LimitsExceeded -AdditionalMessage $LimitMessage))
                        }

                        if ($Retries -lt $MaxRetries) {
                            $Retries++
                            Wait-GitHubRetry -Seconds $WaitSeconds -Reason "$OperationLabel$RateLimitText"
                            continue
                        }

                    }

                }
                elseif ($Code -in 500, 502, 503, 504 -and $CurrentMethod -eq 'GET' -and $Retries -lt $MaxRetries) {

                    # Only GET is retried, a write may have been processed before the gateway error
                    $Retries++
                    Wait-GitHubRetry -Seconds ([math]::Min([math]::Pow(2, $Retries), 60)) -Reason "$OperationLabel$CurrentMethod $CurrentUri returned $Code"
                    continue

                }

                #EndRegion [ Rate limits & retries ]

                $RecordParameters = @{ Response = $Response; Method = $CurrentMethod; Uri = $CurrentUri; OperationId = $OperationId }
                if ($RateLimited) { $RecordParameters['Category'] = 'LimitsExceeded'; $RecordParameters['AdditionalMessage'] = $RateLimitText }
                $PSCmdlet.ThrowTerminatingError((New-GitHubErrorRecord @RecordParameters))

            }

            #Region [ Output ]

            if ($StatusCodeAsBoolean) {
                $Success = ($Code -ge 200 -and $Code -lt 300)
                return $Success
            }

            if ($OutFile) {
                $OutPath    = $PSCmdlet.GetUnresolvedProviderPathFromPSPath($OutFile)
                $OutFolder  = Split-Path -Path $OutPath -Parent
                if ($OutFolder -and -not (Test-Path -Path $OutFolder -PathType Container)) { $null = New-Item -Path $OutFolder -ItemType Directory -Force }
                $FileBytes  = if ($Response.Content) { [byte[]]$Response.Content } else { [byte[]]@() }
                [System.IO.File]::WriteAllBytes($OutPath, $FileBytes)
                Get-Item -LiteralPath $OutPath
                return
            }

            $Parsed = ConvertFrom-GitHubResponse -Content $Response.Content -ContentType $Response.ContentType

            if ($Raw) {
                [pscustomobject]@{
                    StatusCode  = $Code
                    Headers     = $Response.Headers
                    Content     = $Parsed
                    Uri         = $CurrentUri
                }
            }
            elseif ($null -eq $Parsed) {
                # 204 or empty body, nothing to return
            }
            elseif ($Parsed -is [byte[]]) {
                $PSCmdlet.WriteObject($Parsed, $false)
            }
            elseif ($Parsed -is [array]) {
                # Streams every element, an empty array writes nothing
                $Parsed
            }
            elseif ($AllResults -and $Parsed -is [System.Management.Automation.PSCustomObject]) {

                $ItemProperty = $null
                if ($PaginationProperty -and $Parsed.PSObject.Properties[$PaginationProperty]) {
                    $ItemProperty = $Parsed.PSObject.Properties[$PaginationProperty]
                }
                else {
                    $ArrayProperties = @($Parsed.PSObject.Properties | Where-Object { $_.Value -is [array] })
                    if ($ArrayProperties.Count -eq 1) { $ItemProperty = $ArrayProperties[0] }
                }

                if ($ItemProperty) { $ItemProperty.Value }
                else { $Parsed }

            }
            else {
                $Parsed
            }

            #EndRegion [ Output ]

            #Region [ Pagination ]

            if ($AllResults) {
                $Links = Get-GitHubLinkHeader -Link $Response.Headers['link']
                if ($Links.ContainsKey('next')) {
                    $Candidate = [System.Uri]$Links['next']
                    if ($Candidate.Scheme -eq 'https' -and $Candidate.Host -eq $OriginHost) {
                        $NextUri = $Candidate.AbsoluteUri
                    }
                    else {
                        Write-Warning "Pagination stopped, the next page [ $($Links['next']) ] is not on the host [ $OriginHost ]"
                    }
                }
            }

            if ($NextUri) {
                $CurrentUri         = $NextUri
                $CurrentMethod      = 'GET'
                $CurrentBody        = $null
                $CurrentContentType = $null
            }

            #EndRegion [ Pagination ]

        } while ($NextUri)

    }

    end {}

}
