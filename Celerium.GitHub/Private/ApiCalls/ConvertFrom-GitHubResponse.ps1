function ConvertFrom-GitHubResponse {
<#
    .SYNOPSIS
        Converts response bytes into JSON objects, text or bytes

    .DESCRIPTION
        The ConvertFrom-GitHubResponse function converts the content of an HTTP response

        - JSON content types: parsed with ConvertFrom-Json. Dates stay strings on every PowerShell version
          (-DateKind String is used when available, PowerShell 7.5+). JSON arrays are returned as one
          array object (the caller decides how to enumerate), 5.1 & 7 behave the same
        - text/*, xml & the GitHub diff / patch / sha / raw media types: returned as a UTF-8 string
        - everything else: returned as a [byte[]]
        - an empty body returns nothing

        Windows PowerShell 5.1 ConvertFrom-Json has a 2 MB limit, larger documents are parsed with
        JavaScriptSerializer & converted to PSCustomObjects

    .PARAMETER Content
        Response body bytes

    .PARAMETER ContentType
        Response Content-Type header value

    .EXAMPLE
        ConvertFrom-GitHubResponse -Content ([System.Text.Encoding]::UTF8.GetBytes('{"a":1}')) -ContentType 'application/json'

        Returns an object with the property a

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [byte[]]$Content,

        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [AllowEmptyString()]
        [string]$ContentType
    )

    begin {

        function ConvertTo-GitHubJsonObject {
            param ($InputItem)

            if ($InputItem -is [System.Collections.IDictionary]) {
                $Result = [ordered]@{}
                foreach ($Key in $InputItem.Keys) { $Result[[string]$Key] = ConvertTo-GitHubJsonObject -InputItem $InputItem[$Key] }
                return [pscustomobject]$Result
            }
            if ($InputItem -is [System.Collections.IEnumerable] -and $InputItem -isnot [string]) {
                $List = New-Object -TypeName System.Collections.Generic.List[object]
                foreach ($Item in $InputItem) { $List.Add((ConvertTo-GitHubJsonObject -InputItem $Item)) }
                return , $List.ToArray()
            }
            return $InputItem
        }

    }

    process {

        if ($null -eq $Content -or $Content.Length -eq 0) { return }

        $MediaType = ''
        if ($ContentType) { $MediaType = ($ContentType -split ';')[0].Trim().ToLowerInvariant() }

        $Kind = 'Bytes'
        if     ($MediaType -match 'vnd\.github(\.v\d+)?\.(diff|patch|sha|raw)') { $Kind = 'Text' }
        elseif ($MediaType -match 'json')                                       { $Kind = 'Json' }
        elseif ($MediaType -like 'text/*' -or $MediaType -match 'xml' -or $MediaType -match 'javascript') { $Kind = 'Text' }

        switch ($Kind) {

            'Bytes' { return , $Content }

            'Text'  { return ([System.Text.Encoding]::UTF8.GetString($Content)).TrimStart([char]0xFEFF) }

            'Json'  {

                $Text = ([System.Text.Encoding]::UTF8.GetString($Content)).TrimStart([char]0xFEFF)
                if ([string]::IsNullOrWhiteSpace($Text)) { return }

                $IsArray = $Text.TrimStart()[0] -eq '['

                $JsonParameters = @{ InputObject = $Text }
                if ($null -eq $Script:GitHubModuleJsonDateKindSupported) {
                    $Script:GitHubModuleJsonDateKindSupported = (Get-Command -Name ConvertFrom-Json).Parameters.ContainsKey('DateKind')
                }
                if ($Script:GitHubModuleJsonDateKindSupported) { $JsonParameters['DateKind'] = 'String' }

                if ($PSVersionTable.PSEdition -eq 'Desktop' -and $Text.Length -gt 2000000) {
                    Add-Type -AssemblyName System.Web.Extensions
                    $Serializer = New-Object -TypeName System.Web.Script.Serialization.JavaScriptSerializer
                    $Serializer.MaxJsonLength   = [int]::MaxValue
                    $Serializer.RecursionLimit  = 1000
                    $Parsed = ConvertTo-GitHubJsonObject -InputItem ($Serializer.DeserializeObject($Text))
                }
                else {
                    $Parsed = ConvertFrom-Json @JsonParameters
                }

                if ($IsArray) {
                    # 5.1 returns the array as one object, 7+ enumerates it, normalise to one array
                    $Items = @($Parsed)
                    if ($Items.Count -eq 1 -and $Items[0] -is [array]) { $Items = $Items[0] }
                    return , $Items
                }

                return $Parsed

            }

        }

    }

    end {}

}
