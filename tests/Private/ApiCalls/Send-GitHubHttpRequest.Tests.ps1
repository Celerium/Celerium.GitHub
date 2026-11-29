<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Send-GitHubHttpRequest.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Send-GitHubHttpRequest private function

.DESCRIPTION
    The function is tested against a local System.Net.HttpListener on 127.0.0.1, no internet access is used

.PARAMETER ModuleName
    The name of the local module to import

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.LINK
    https://celerium.org
#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.GitHub',

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory = $true)]
    [ValidateSet('built', 'notBuilt')]
    [string]$BuildTarget
)

BeforeAll {
    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

    # Local listener that serves a few canned routes in a separate runspace
    $ListenerStarted = $false
    $Port = $null
    foreach ($Candidate in (Get-Random -InputObject (49152..65000) -Count 8)) {
        $Listener = New-Object -TypeName System.Net.HttpListener
        $Listener.Prefixes.Add("http://127.0.0.1:$Candidate/")
        try     { $Listener.Start(); $Port = $Candidate; $ListenerStarted = $true; break }
        catch   { $Listener.Close() }
    }

    if ($ListenerStarted) {

        $Worker = [powershell]::Create()
        $null = $Worker.AddScript({
            param ($Listener)

            while ($Listener.IsListening) {
                try { $Context = $Listener.GetContext() } catch { break }

                $Request    = $Context.Request
                $Response   = $Context.Response
                $Bytes      = [byte[]]@()

                switch -Regex ($Request.Url.AbsolutePath) {

                    '^/echo$' {
                        $Reader = New-Object -TypeName System.IO.StreamReader -ArgumentList $Request.InputStream, ([System.Text.Encoding]::UTF8)
                        $Body   = $Reader.ReadToEnd()
                        $Echo   = @{
                            method          = $Request.HttpMethod
                            body            = $Body
                            bodyLength      = $Request.ContentLength64
                            contentType     = $Request.ContentType
                            accept          = $Request.Headers['Accept']
                            userAgent       = $Request.UserAgent
                            authorization   = $Request.Headers['Authorization']
                            apiVersion      = $Request.Headers['X-GitHub-Api-Version']
                            custom          = $Request.Headers['X-Custom']
                        }
                        $Bytes = [System.Text.Encoding]::UTF8.GetBytes(($Echo | ConvertTo-Json -Compress))
                        $Response.StatusCode = 200
                        $Response.ContentType = 'application/json; charset=utf-8'
                        $Response.Headers.Add('X-RateLimit-Remaining', '41')
                        $Response.Headers.Add('X-GitHub-Request-Id', 'REQ-1')
                    }
                    '^/missing$' {
                        $Bytes = [System.Text.Encoding]::UTF8.GetBytes('nope')
                        $Response.StatusCode = 404
                        $Response.ContentType = 'text/plain'
                    }
                    '^/redirect$' {
                        $Response.StatusCode = 302
                        $Response.RedirectLocation = '/echo'
                    }
                    '^/binary$' {
                        $Bytes = [byte[]](0..255)
                        $Response.StatusCode = 200
                        $Response.ContentType = 'application/octet-stream'
                    }
                    '^/empty$' {
                        $Response.StatusCode = 204
                    }
                    '^/slow$' {
                        Start-Sleep -Seconds 4
                        $Response.StatusCode = 200
                    }
                }

                try {
                    $Response.ContentLength64 = $Bytes.Length
                    if ($Bytes.Length -gt 0) { $Response.OutputStream.Write($Bytes, 0, $Bytes.Length) }
                }
                catch { Write-Verbose 'client went away' }
                finally { $Response.Close() }
            }
        }).AddArgument($Listener)
        $Handle = $Worker.BeginInvoke()

    }
}

AfterAll {
    if ($ListenerStarted) {
        $Listener.Stop()
        $Listener.Close()
        $Worker.Dispose()
    }
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
}

Describe "Testing the HTTP transport with [ $PesterTestName ]" -Tag @('ApiCalls') {

    It "A local listener could be started" {
        $ListenerStarted | Should -BeTrue
    }

    Context "[ Send-GitHubHttpRequest ] testing function" {

        It "Returns StatusCode, ReasonPhrase, Headers, ContentType & Content" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method GET -Uri "http://127.0.0.1:$Port/echo" -Headers @{ 'Accept' = 'application/vnd.github+json'; 'User-Agent' = 'Test/1.0' }
            }
            $Result.StatusCode      | Should -Be 200
            $Result.ReasonPhrase    | Should -Be 'OK'
            $Result.ContentType     | Should -Match '^application/json'
            , $Result.Content       | Should -BeOfType [byte[]]
            $Result.Headers         | Should -BeOfType [hashtable]
        }

        It "Sends the request headers exactly as given" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method GET -Uri "http://127.0.0.1:$Port/echo" -Headers @{
                    'Accept' = 'application/vnd.github+json'; 'User-Agent' = 'Celerium.GitHub/9.9 (PowerShell test; os)'
                    'Authorization' = 'Bearer abc123'; 'X-GitHub-Api-Version' = '2026-03-10'; 'X-Custom' = 'yes'
                }
            }
            $Echo = [System.Text.Encoding]::UTF8.GetString($Result.Content) | ConvertFrom-Json
            $Echo.method        | Should -Be 'GET'
            $Echo.accept        | Should -Be 'application/vnd.github+json'
            $Echo.userAgent     | Should -Be 'Celerium.GitHub/9.9 (PowerShell test; os)'
            $Echo.authorization | Should -Be 'Bearer abc123'
            $Echo.apiVersion    | Should -Be '2026-03-10'
            $Echo.custom        | Should -Be 'yes'
        }

        It "Reads response & content headers into a case insensitive hashtable" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method GET -Uri "http://127.0.0.1:$Port/echo" -Headers @{ 'User-Agent' = 'Test/1.0' }
            }
            $Result.Headers['x-ratelimit-remaining']    | Should -Be '41'
            $Result.Headers['X-RateLimit-Remaining']    | Should -Be '41'
            $Result.Headers['X-GitHub-Request-Id']      | Should -Be 'REQ-1'
            $Result.Headers['Content-Type']             | Should -Match 'application/json'
            $Result.Headers['content-length']           | Should -Not -BeNullOrEmpty
        }

        It "Sends body bytes with the content type on the content headers" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method POST -Uri "http://127.0.0.1:$Port/echo" -Headers @{ 'User-Agent' = 'Test/1.0' } `
                    -Body ([System.Text.Encoding]::UTF8.GetBytes('{"title":"caf' + [char]0x00E9 + '"}')) -ContentType 'application/json; charset=utf-8'
            }
            $Echo = [System.Text.Encoding]::UTF8.GetString($Result.Content) | ConvertFrom-Json
            $Echo.method        | Should -Be 'POST'
            $Echo.contentType   | Should -Be 'application/json; charset=utf-8'
            $Echo.body          | Should -Be ('{"title":"caf' + [char]0x00E9 + '"}')
        }

        It "Sends binary bodies unchanged" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method PUT -Uri "http://127.0.0.1:$Port/echo" -Headers @{ 'User-Agent' = 'Test/1.0' } -Body ([byte[]](65, 66, 67)) -ContentType 'application/octet-stream'
            }
            $Echo = [System.Text.Encoding]::UTF8.GetString($Result.Content) | ConvertFrom-Json
            $Echo.body          | Should -Be 'ABC'
            $Echo.bodyLength    | Should -Be 3
        }

        It "Sends Content-Length 0 for a write without a body" -ForEach @(@{ Method = 'PUT' }, @{ Method = 'POST' }, @{ Method = 'PATCH' }) {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port; Method = $Method } -ScriptBlock {
                Send-GitHubHttpRequest -Method $Method -Uri "http://127.0.0.1:$Port/echo" -Headers @{ 'User-Agent' = 'Test/1.0' }
            }
            $Echo = [System.Text.Encoding]::UTF8.GetString($Result.Content) | ConvertFrom-Json
            $Echo.method        | Should -Be $Method
            $Echo.bodyLength    | Should -Be 0
        }

        It "Supports DELETE" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method DELETE -Uri "http://127.0.0.1:$Port/echo" -Headers @{ 'User-Agent' = 'Test/1.0' }
            }
            ([System.Text.Encoding]::UTF8.GetString($Result.Content) | ConvertFrom-Json).method | Should -Be 'DELETE'
        }

        It "Does not throw on an HTTP error status" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method GET -Uri "http://127.0.0.1:$Port/missing" -Headers @{ 'User-Agent' = 'Test/1.0' }
            }
            $Result.StatusCode | Should -Be 404
            [System.Text.Encoding]::UTF8.GetString($Result.Content) | Should -Be 'nope'
        }

        It "Does not follow redirects" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method GET -Uri "http://127.0.0.1:$Port/redirect" -Headers @{ 'User-Agent' = 'Test/1.0' }
            }
            $Result.StatusCode | Should -Be 302
            $Result.Headers['Location'] | Should -Match '/echo$'
        }

        It "Returns every byte of a binary response" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method GET -Uri "http://127.0.0.1:$Port/binary" -Headers @{ 'User-Agent' = 'Test/1.0' }
            }
            $Result.Content.Length  | Should -Be 256
            $Result.Content[255]    | Should -Be 255
            $Result.ContentType     | Should -Be 'application/octet-stream'
        }

        It "Returns an empty content array for a 204" {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock {
                Send-GitHubHttpRequest -Method GET -Uri "http://127.0.0.1:$Port/empty" -Headers @{ 'User-Agent' = 'Test/1.0' }
            }
            $Result.StatusCode      | Should -Be 204
            $Result.Content.Length  | Should -Be 0
        }

        It "Throws on a transport failure" {
            { InModuleScope -ModuleName $ModuleName -ScriptBlock { Send-GitHubHttpRequest -Method GET -Uri 'http://127.0.0.1:1/' -Headers @{ 'User-Agent' = 'Test/1.0' } -TimeoutSeconds 5 } } |
                Should -Throw '*failed*'
        }

        It "Throws when the timeout is reached" {
            { InModuleScope -ModuleName $ModuleName -Parameters @{ Port = $Port } -ScriptBlock { Send-GitHubHttpRequest -Method GET -Uri "http://127.0.0.1:$Port/slow" -Headers @{ 'User-Agent' = 'Test/1.0' } -TimeoutSeconds 1 } } |
                Should -Throw '*timed out*'
        }

    }

}
