function ConvertTo-GitHubQueryString {
<#
    .SYNOPSIS
        Converts a hashtable into a url query string

    .DESCRIPTION
        The ConvertTo-GitHubQueryString function builds a query string (without the leading '?') from a hashtable

        - Keys & values are escaped with [Uri]::EscapeDataString (RFC 3986)
        - $null values are skipped
        - Booleans & switches become true / false
        - [datetime] values become yyyy-MM-ddTHH:mm:ssZ (UTC)
        - Arrays become repeated keys (key=a&key=b) unless the key is listed in -CommaSeparatedParameter (key=a,b)
        - Keys are sorted so the output is stable

    .PARAMETER Query
        Hashtable of query parameters, keys are the names used by the GitHub API (per_page)

    .PARAMETER CommaSeparatedParameter
        Keys whose array values are sent as one comma separated value

    .EXAMPLE
        ConvertTo-GitHubQueryString -Query @{ per_page = 100; state = 'open' }

        Returns: per_page=100&state=open

    .EXAMPLE
        ConvertTo-GitHubQueryString -Query @{ labels = 'a', 'b' } -CommaSeparatedParameter 'labels'

        Returns: labels=a,b

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [CmdletBinding()]
    [OutputType([string])]
    param (
        [Parameter(Mandatory = $true, ValueFromPipeline = $true)]
        [AllowNull()]
        [hashtable]$Query,

        [Parameter(Mandatory = $false)]
        [string[]]$CommaSeparatedParameter = @()
    )

    begin {

        $FormatValue = {
            param($Value)
            if ($Value -is [bool] -or $Value -is [System.Management.Automation.SwitchParameter]) { return $(if ([bool]$Value) { 'true' } else { 'false' }) }
            if ($Value -is [datetime])          { return $Value.ToUniversalTime().ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", [System.Globalization.CultureInfo]::InvariantCulture) }
            if ($Value -is [datetimeoffset])    { return $Value.UtcDateTime.ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", [System.Globalization.CultureInfo]::InvariantCulture) }
            if ($Value -is [System.IFormattable]) { return $Value.ToString($null, [System.Globalization.CultureInfo]::InvariantCulture) }
            return [string]$Value
        }

    }

    process {

        if (-not $Query -or $Query.Count -eq 0) { return '' }

        $Pairs = foreach ($Key in ($Query.Keys | Sort-Object)) {

            $Value = $Query[$Key]
            if ($null -eq $Value) { continue }

            $EscapedKey = [System.Uri]::EscapeDataString([string]$Key)

            if ($Value -is [System.Collections.IEnumerable] -and $Value -isnot [string]) {

                $Items = @(foreach ($Item in $Value) { if ($null -ne $Item) { [System.Uri]::EscapeDataString([string](& $FormatValue $Item)) } })
                if ($Items.Count -eq 0) { continue }

                if ($Key -in $CommaSeparatedParameter) { "$EscapedKey=$($Items -join ',')" }
                else { foreach ($Item in $Items) { "$EscapedKey=$Item" } }

            }
            else {
                "$EscapedKey=$([System.Uri]::EscapeDataString([string](& $FormatValue $Value)))"
            }

        }

        return ($Pairs -join '&')

    }

    end {}

}
