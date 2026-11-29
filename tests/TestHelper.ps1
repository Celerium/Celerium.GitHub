# Shared helpers for the Celerium.GitHub Pester tests
# This file is dot-sourced by each test file & is not a test file itself
#
# Helper functions (names are stable, other test files depend on them)
#
#   Get-TestRootPath            Repository root
#   Get-TestModulePath          Folder of the module under test (-ModuleName -Version -BuildTarget built|notBuilt)
#   Import-TestModule           Imports the module under test. GITHUB_TOKEN & GH_TOKEN are cleared during the import &
#                               the tests unless -KeepEnvironment is used. Reset-TestModuleState is called after import
#   Remove-TestModule           Removes the module & restores the environment variables
#   Reset-TestModuleState       Resets the in-memory module state (token, uris, settings, last response) & the HTTP mock queue
#   Get-TestEndpointData        Reads docs/endpoints.csv (Implemented, NotImplemented, Internal, Rows). Tolerates a missing file
#   Get-TestSpecPath            Full path of docs/api.github.com.<version>.json (newest) or $null
#   New-TestHttpResponse        Builds the object returned by Send-GitHubHttpRequest (-StatusCode -Body -Headers -ContentType)
#   Set-TestHttpQueue           Queues responses that the mocked Send-GitHubHttpRequest returns, in order (-ModuleName -Response)
#   Get-TestHttpMockScript      Returns the -MockWith scriptblock for Send-GitHubHttpRequest (records the call, returns the next queued response)
#   Get-TestHttpCall            Returns the requests the mocked Send-GitHubHttpRequest received (-ModuleName)
#   Get-TestParameterValue      Creates a value that is valid for a command parameter
#   Get-TestParameterSet        Creates a hashtable of values for the (mandatory) parameters of a command
#   Test-IsWindowsPlatform      $true on Windows PowerShell & PowerShell on Windows
#   Add-FakeHttpException       Adds the FakeHttpException type
#   Invoke-TestChildProcess     Runs a child pwsh/powershell process (-FilePath -ArgumentList) & returns ExitCode, Output
#                               (plain text lines, stderr merged) & Text. Safe under ErrorActionPreference Stop
#
# Mocking pattern (inside a test file, the module name must be given to Mock)
#
#   BeforeEach {
#       Reset-TestModuleState -ModuleName $ModuleName
#       Mock -ModuleName $ModuleName Wait-GitHubRetry { }
#       Mock -ModuleName $ModuleName Send-GitHubHttpRequest -MockWith (Get-TestHttpMockScript)
#       # then in a test: Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ a = 1 })
#       #                 Invoke-GitHubRequest ...; (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri
#   }

function Get-TestRootPath {
    # The tests folder lives directly under the repository root
    return (Split-Path -Path $PSScriptRoot -Parent)
}

function Get-TestModulePath {
    param (
        [Parameter(Mandatory = $true)]
        [string]$ModuleName,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [ValidateSet('built', 'notBuilt')]
        [string]$BuildTarget
    )

    $RootPath = Get-TestRootPath

    switch ($BuildTarget) {
        'built'     { return Join-Path -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath $ModuleName) -ChildPath $Version }
        'notBuilt'  { return Join-Path -Path $RootPath -ChildPath $ModuleName }
    }
}

function Import-TestModule {
    <#
        Imports the module that is being tested

        Environment variables used to authenticate are removed during the import & the tests so that
        unit tests always start from a clean state, unless -KeepEnvironment is used (live tests)
    #>
    param (
        [Parameter(Mandatory = $true)]
        [string]$ModuleName,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [ValidateSet('built', 'notBuilt')]
        [string]$BuildTarget,

        [switch]$KeepEnvironment
    )

    $ModulePath = Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
    $ModulePsd1 = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psd1"

    if (Get-Module -Name $ModuleName) { Remove-Module -Name $ModuleName -Force }

    if (-not $KeepEnvironment) {
        # Saved in a script scoped variable so Remove-TestModule can restore them
        if (-not $Script:TestSavedEnvironment) { $Script:TestSavedEnvironment = @{} }
        foreach ($Name in 'GITHUB_TOKEN', 'GH_TOKEN') {
            if (-not $Script:TestSavedEnvironment.ContainsKey($Name)) { $Script:TestSavedEnvironment[$Name] = [Environment]::GetEnvironmentVariable($Name) }
            [Environment]::SetEnvironmentVariable($Name, $null)
        }
    }

    Import-Module -Name $ModulePsd1 -Force -ErrorAction Stop *> $null

    Reset-TestModuleState -ModuleName $ModuleName
}

function Remove-TestModule {
    param ([string]$ModuleName)

    if (Get-Module -Name $ModuleName) { Remove-Module -Name $ModuleName -Force }

    if ($Script:TestSavedEnvironment) {
        foreach ($Name in $Script:TestSavedEnvironment.Keys) { [Environment]::SetEnvironmentVariable($Name, $Script:TestSavedEnvironment[$Name]) }
        $Script:TestSavedEnvironment = $null
    }
}

function Reset-TestModuleState {
    <#
        Resets the module state to the defaults without reading the saved settings file & prepares the HTTP mock queues
    #>
    param ([string]$ModuleName = 'Celerium.GitHub')

    $Module = Get-Module -Name $ModuleName
    if (-not $Module) { return }

    & $Module {
        Initialize-GitHubModuleState -SkipConfigImport
        $Script:TestHttpCalls = New-Object -TypeName System.Collections.Generic.List[object]
        $Script:TestHttpQueue = New-Object -TypeName System.Collections.Queue
        $Script:TestHttpHandler = {
            param ($Call)
            $Script:TestHttpCalls.Add($Call)
            $Item = $Script:TestHttpQueue.Dequeue()
            if ($Item -is [scriptblock])                            { & $Item $Call }
            elseif ($Item -is [System.Exception] -or $Item -is [string]) { throw $Item }
            else                                                    { $Item }
        }
    }
}

function Set-TestHttpQueue {
    <#
        Queues the responses returned (in order) by a mocked Send-GitHubHttpRequest

        An item can be a response object from New-TestHttpResponse, an [ErrorRecord]/[Exception]/[string] (thrown as a
        transport failure) or a scriptblock (invoked with the call hashtable, must return a response)
    #>
    param (
        [string]$ModuleName = 'Celerium.GitHub',

        [Parameter(Mandatory = $true)]
        [object[]]$Response
    )

    $Module = Get-Module -Name $ModuleName
    & $Module {
        param ($Items)
        $Script:TestHttpCalls = New-Object -TypeName System.Collections.Generic.List[object]
        $Script:TestHttpQueue = New-Object -TypeName System.Collections.Queue
        foreach ($Item in $Items) { $Script:TestHttpQueue.Enqueue($Item) }
    } $Response
}

function Get-TestHttpMockScript {
    # The mock body can not see $Script: of the module, so it reaches into the module session state explicitly
    return {
        & (Get-Module -Name 'Celerium.GitHub') {
            param ($Call)
            & $Script:TestHttpHandler $Call
        } @{ Method = $Method; Uri = $Uri; Headers = $Headers; Body = $Body; ContentType = $ContentType }
    }
}

function Get-TestHttpCall {
    # Returns the calls recorded by the mocked Send-GitHubHttpRequest as an array of hashtables
    param ([string]$ModuleName = 'Celerium.GitHub')

    $Module = Get-Module -Name $ModuleName
    return , @(& $Module { $Script:TestHttpCalls.ToArray() })
}

function New-TestHttpResponse {
    <#
        Builds the object that Send-GitHubHttpRequest returns

        -Body can be a [byte[]] (octet-stream), a [string] (sent as is) or any other object (converted to JSON)
        -ContentType defaults to application/json; charset=utf-8 for strings & objects & application/octet-stream for bytes
    #>
    param (
        [int]$StatusCode = 200,

        [AllowNull()]
        [object]$Body,

        [hashtable]$Headers = @{},

        [string]$ContentType,

        [string]$ReasonPhrase
    )

    $Reasons = @{ 200 = 'OK'; 201 = 'Created'; 202 = 'Accepted'; 204 = 'No Content'; 301 = 'Moved Permanently'; 302 = 'Found'; 303 = 'See Other'; 307 = 'Temporary Redirect'; 308 = 'Permanent Redirect'
                  400 = 'Bad Request'; 401 = 'Unauthorized'; 403 = 'Forbidden'; 404 = 'Not Found'; 409 = 'Conflict'; 422 = 'Unprocessable Entity'; 429 = 'Too Many Requests'
                  500 = 'Internal Server Error'; 502 = 'Bad Gateway'; 503 = 'Service Unavailable'; 504 = 'Gateway Timeout' }

    [byte[]]$Bytes = @()
    if ($null -ne $Body) {
        if ($Body -is [byte[]]) {
            $Bytes = $Body
            if (-not $ContentType) { $ContentType = 'application/octet-stream' }
        }
        else {
            $Text = if ($Body -is [string]) { $Body } else { ConvertTo-Json -InputObject $Body -Depth 20 -Compress }
            $Bytes = [System.Text.Encoding]::UTF8.GetBytes($Text)
            if (-not $ContentType) { $ContentType = 'application/json; charset=utf-8' }
        }
    }

    $ResponseHeaders = @{}
    foreach ($Key in $Headers.Keys) { $ResponseHeaders[[string]$Key] = [string]$Headers[$Key] }
    if ($ContentType) { $ResponseHeaders['content-type'] = $ContentType }

    if (-not $ReasonPhrase) { $ReasonPhrase = $Reasons[$StatusCode] }

    [pscustomobject]@{
        StatusCode      = $StatusCode
        ReasonPhrase    = $ReasonPhrase
        Headers         = $ResponseHeaders
        ContentType     = $ContentType
        Content         = $Bytes
    }
}

function Add-FakeHttpException {
    # Windows PowerShell & PowerShell Core use different exception types, this type works for both
    if (-not ('FakeHttpException' -as [type])) {
        Add-Type -TypeDefinition @'
public class FakeHttpException : System.Exception
{
    public object Response { get; set; }
    public FakeHttpException(string message) : base(message) { }
}
'@
    }
}

function Get-TestEndpointData {
    # Reads the docs/endpoints.csv tracking file used to generate the public functions & documentation
    # Columns: Category,EndpointUri,Method,Function,Example,Complete,Notes,Alias,OperationId,Subcategory,Deprecated,InDocumentation,DocumentationUrl
    $CsvPath = Join-Path -Path (Join-Path -Path (Get-TestRootPath) -ChildPath 'docs') -ChildPath 'endpoints.csv'
    $Rows    = if (Test-Path -Path $CsvPath -PathType Leaf) { @(Import-Csv -Path $CsvPath) } else { @() }

    $Implemented = @($Rows | Where-Object { $_.Category -ne 'Internal' -and $_.Function -and $_.Complete -eq 'Yes' } | ForEach-Object {

        # Pester only exposes the keys of hashtables as variables in -ForEach tests
        @{
            FunctionName    = $_.Function
            Alias           = $_.Alias
            OperationId     = $_.OperationId
            Category        = $_.Category
            Subcategory     = $_.Subcategory
            EndpointUri     = $_.EndpointUri
            HttpMethod      = $_.Method
            IsWrite         = $_.Method -in 'POST', 'PUT', 'PATCH', 'DELETE'
            IsDeprecated    = $_.Deprecated -eq 'Yes'
            IsFile          = $_.Notes -like '*File download*'
            IsUpload        = $_.Notes -like '*Upload endpoint*'
            IsBoolean       = $_.Notes -like '*Boolean*'
            PathPattern     = '^' + ([regex]::Escape($_.EndpointUri) -replace '\\\{[^}]+\}', '[^/]+') + '$'
            PathParameters  = ([regex]::Matches($_.EndpointUri, '\{[^}]+\}')).Count
        }
    })

    [PSCustomObject]@{
        Implemented     = $Implemented
        NotImplemented  = @($Rows | Where-Object { $_.Category -ne 'Internal' -and -not ($_.Function -and $_.Complete -eq 'Yes') })
        Internal        = @($Rows | Where-Object { $_.Category -eq 'Internal' })
        Rows            = $Rows
    }
}

function Get-TestSpecPath {
    # The newest docs/api.github.com.<version>.json file, which is the OpenAPI description the functions are generated from
    $Files = @(Get-ChildItem -Path (Join-Path -Path (Get-TestRootPath) -ChildPath 'docs') -Filter 'api.github.com.*.json' -File -ErrorAction SilentlyContinue | Sort-Object -Property Name -Descending)

    if ($Files.Count -eq 0) { return $null }
    return $Files[0].FullName
}

function Test-IsWindowsPlatform {
    return ($PSVersionTable.PSEdition -eq 'Desktop' -or $IsWindows)
}

function Invoke-TestChildProcess {
    <#
        Runs a child PowerShell process & returns its exit code & output as plain text

        - The error stream of the child is merged into the output. ErrorActionPreference is set to Continue in this
          scope because GitHub Actions runs Windows PowerShell 5.1 steps with ErrorActionPreference Stop, & in 5.1 a
          redirected stderr line of a native command is an error record that would otherwise stop the test
        - ANSI escape sequences & other control characters are removed, they are not valid in the NUnit XML report
    #>
    param (
        [Parameter(Mandatory = $true)]
        [string]$FilePath,

        [Parameter(Mandatory = $true)]
        [string[]]$ArgumentList
    )

    $ErrorActionPreference = 'Continue'

    $RawOutput  = & $FilePath @ArgumentList 2>&1
    $ExitCode   = $LASTEXITCODE

    $Lines = foreach ($Item in $RawOutput) {
        $Text = if ($Item -is [System.Management.Automation.ErrorRecord]) { $Item.Exception.Message } else { [string]$Item }
        $Text -replace '\x1B\[[0-9;?]*[ -/]*[@-~]', '' -replace '[\x00-\x08\x0B\x0C\x0E-\x1F]', ''
    }

    [pscustomobject]@{
        ExitCode    = $ExitCode
        Output      = @($Lines)
        Text        = (@($Lines) -join [System.Environment]::NewLine)
    }
}

function Get-TestParameterValue {
    # Creates a value that is valid for a function parameter
    param (
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.ParameterMetadata]$Parameter
    )

    $ValidateSet    = $Parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateSetAttribute] } | Select-Object -First 1
    $ValidateRange  = $Parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateRangeAttribute] } | Select-Object -First 1
    $Type           = $Parameter.ParameterType
    $ElementType    = if ($Type.IsArray) { $Type.GetElementType() } else { $Type }
    if ([System.Nullable]::GetUnderlyingType($ElementType)) { $ElementType = [System.Nullable]::GetUnderlyingType($ElementType) }

    $Value = if ($ValidateSet)                                      { $ValidateSet.ValidValues[0] }
             elseif ($ElementType -eq [string])                     { 'abc' }
             elseif ($ElementType -eq [int64] -or $ElementType -eq [int]) { if ($ValidateRange) { $ValidateRange.MinRange } else { 5 } }
             elseif ($ElementType -eq [double])                     { 1.5 }
             elseif ($ElementType -eq [bool])                       { $true }
             elseif ($ElementType -eq [datetime])                   { New-Object -TypeName System.DateTime -ArgumentList 2025, 1, 2, 3, 4, 5, ([System.DateTimeKind]::Utc) }
             elseif ($ElementType -eq [hashtable])                  { @{ a = 1 } }
             else                                                   { 'abc' }

    if ($Type.IsArray) { return , @($Value) }
    return $Value
}

function Get-TestParameterSet {
    # Creates a hashtable of values for either the mandatory parameters or every parameter that is not a switch
    # of one parameter set of a command
    param (
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.CommandInfo]$Command,

        [string]$ParameterSetName,

        [switch]$All
    )

    $Common = [System.Management.Automation.PSCmdlet]::CommonParameters + [System.Management.Automation.PSCmdlet]::OptionalCommonParameters
    $Set    = @{}

    $SetInfo = if ($ParameterSetName -and $Command.ParameterSets.Count -gt 1) { $Command.ParameterSets | Where-Object { $_.Name -eq $ParameterSetName } | Select-Object -First 1 }
               elseif ($Command.DefaultParameterSet) { $Command.ParameterSets | Where-Object { $_.Name -eq $Command.DefaultParameterSet } | Select-Object -First 1 }
               else { $Command.ParameterSets | Select-Object -First 1 }

    foreach ($Parameter in $SetInfo.Parameters) {

        # -OutFile would save a file, the request functions are mocked so it is never needed
        if ($Parameter.Name -in $Common -or $Parameter.Name -eq 'OutFile' -or $Parameter.ParameterType -eq [switch]) { continue }

        if ($All -or $Parameter.IsMandatory) { $Set[$Parameter.Name] = Get-TestParameterValue -Parameter $Command.Parameters[$Parameter.Name] }

    }

    return $Set
}
