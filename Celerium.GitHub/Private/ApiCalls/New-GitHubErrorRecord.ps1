function New-GitHubErrorRecord {
<#
    .SYNOPSIS
        Creates an ErrorRecord for a failed GitHub API request

    .DESCRIPTION
        The New-GitHubErrorRecord function converts a non-success response into a System.Management.Automation.ErrorRecord

        Message  : GitHub API [<code> <reason>] <METHOD> <path>: <message> (<documentation_url>)
                   followed by one line per entry of the errors[] array of the response body
        ErrorId  : GitHubApi.<code>
        Category : 401 AuthenticationError, 403 PermissionDenied, 404 ObjectNotFound, 409 ResourceExists,
                   422 InvalidData, 429 LimitsExceeded, 5xx ConnectionError, otherwise NotSpecified
        TargetObject : [pscustomobject] StatusCode, Method, Uri, Message, DocumentationUrl, Errors, RequestId

    .PARAMETER Response
        The object returned by Send-GitHubHttpRequest

    .PARAMETER Method
        HTTP method of the request

    .PARAMETER Uri
        Uri of the request

    .PARAMETER OperationId
        Optional OpenAPI operationId added to the message

    .PARAMETER Category
        Override the ErrorCategory

    .PARAMETER AdditionalMessage
        Text added to the end of the message (used for rate limit reset times)

    .EXAMPLE
        New-GitHubErrorRecord -Response $Response -Method GET -Uri 'https://api.github.com/repos/a/b'

        Returns an ErrorRecord, use $PSCmdlet.ThrowTerminatingError() to throw it

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'Only creates an in-memory ErrorRecord object, it does not change the state of the system')]
    [CmdletBinding()]
    [OutputType([System.Management.Automation.ErrorRecord])]
    param (
        [Parameter(Mandatory = $true)]
        [psobject]$Response,

        [Parameter(Mandatory = $true)]
        [string]$Method,

        [Parameter(Mandatory = $true)]
        [string]$Uri,

        [Parameter(Mandatory = $false)]
        [string]$OperationId,

        [Parameter(Mandatory = $false)]
        [System.Management.Automation.ErrorCategory]$Category,

        [Parameter(Mandatory = $false)]
        [string]$AdditionalMessage
    )

    begin {}

    process {

        $Code   = [int]$Response.StatusCode
        $Body   = $null
        $Text   = $null

        if ($Response.Content -and $Response.Content.Length -gt 0) {
            $Text = [System.Text.Encoding]::UTF8.GetString($Response.Content)
            if ($Response.ContentType -match 'json') {
                try     { $Body = ConvertFrom-GitHubResponse -Content $Response.Content -ContentType $Response.ContentType }
                catch   { $Body = $null }
            }
        }

        $Message = $null
        $DocumentationUrl = $null
        $Errors = $null

        if ($Body -and $Body -isnot [array]) {
            if ($Body.PSObject.Properties['message'])           { $Message          = [string]$Body.message }
            if ($Body.PSObject.Properties['documentation_url']) { $DocumentationUrl = [string]$Body.documentation_url }
            if ($Body.PSObject.Properties['errors'])            { $Errors           = $Body.errors }
        }
        if (-not $Message) {
            if ($Text -and $Text.Length -le 500)    { $Message = $Text.Trim() }
            elseif ($Response.ReasonPhrase)         { $Message = [string]$Response.ReasonPhrase }
            else                                    { $Message = 'No error message returned' }
        }

        $Path = $Uri
        try { $Path = ([System.Uri]$Uri).AbsolutePath } catch { Write-Verbose "Could not parse [ $Uri ] as a uri" }

        $Reason     = if ($Response.ReasonPhrase) { " $($Response.ReasonPhrase)" } else { '' }
        $Operation  = if ($OperationId) { "[$OperationId] " } else { '' }
        $Full       = "GitHub API [$Code$Reason] $Operation$Method $Path`: $Message"
        if ($DocumentationUrl) { $Full += " ($DocumentationUrl)" }

        if ($Errors) {
            foreach ($Detail in @($Errors)) {
                if ($Detail -is [string]) { $Full += "`n  - $Detail"; continue }
                $Parts = foreach ($Name in 'resource', 'field', 'code', 'message', 'value') {
                    if ($Detail.PSObject.Properties[$Name] -and $null -ne $Detail.$Name) { "$Name=$($Detail.$Name)" }
                }
                $Full += "`n  - $($Parts -join ' ')"
            }
        }

        if ($AdditionalMessage) { $Full += "`n$AdditionalMessage" }

        if (-not $PSBoundParameters.ContainsKey('Category')) {
            $Category = switch ($Code) {
                401     { [System.Management.Automation.ErrorCategory]::AuthenticationError }
                403     { [System.Management.Automation.ErrorCategory]::PermissionDenied }
                404     { [System.Management.Automation.ErrorCategory]::ObjectNotFound }
                409     { [System.Management.Automation.ErrorCategory]::ResourceExists }
                422     { [System.Management.Automation.ErrorCategory]::InvalidData }
                429     { [System.Management.Automation.ErrorCategory]::LimitsExceeded }
                default {
                    if ($Code -ge 500 -and $Code -le 599) { [System.Management.Automation.ErrorCategory]::ConnectionError }
                    else { [System.Management.Automation.ErrorCategory]::NotSpecified }
                }
            }
        }

        $Target = [pscustomobject]@{
            StatusCode       = $Code
            Method           = $Method
            Uri              = $Uri
            Message          = $Message
            DocumentationUrl = $DocumentationUrl
            Errors           = $Errors
            RequestId        = $(if ($Response.Headers) { $Response.Headers['x-github-request-id'] } else { $null })
        }

        if ($PSVersionTable.PSEdition -eq 'Desktop') { Add-Type -AssemblyName System.Net.Http }
        $Exception = New-Object -TypeName System.Net.Http.HttpRequestException -ArgumentList $Full

        New-Object -TypeName System.Management.Automation.ErrorRecord -ArgumentList $Exception, "GitHubApi.$Code", $Category, $Target

    }

    end {}

}
