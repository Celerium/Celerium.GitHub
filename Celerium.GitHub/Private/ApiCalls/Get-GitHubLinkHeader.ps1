function Get-GitHubLinkHeader {
<#
    .SYNOPSIS
        Parses an HTTP Link header

    .DESCRIPTION
        The Get-GitHubLinkHeader function converts a Link header such as
        '<https://api.github.com/x?page=2>; rel="next", <https://api.github.com/x?page=5>; rel="last"'
        into a hashtable of rel -> url

    .PARAMETER Link
        Value of the Link header

    .EXAMPLE
        (Get-GitHubLinkHeader -Link '<https://api.github.com/x?page=2>; rel="next"')['next']

        Returns: https://api.github.com/x?page=2

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [CmdletBinding()]
    [OutputType([hashtable])]
    param (
        [Parameter(Mandatory = $false, ValueFromPipeline = $true)]
        [AllowNull()]
        [AllowEmptyString()]
        [string]$Link
    )

    begin {}

    process {

        $Relations = @{}

        if ([string]::IsNullOrWhiteSpace($Link)) { return $Relations }

        # URLs may contain commas, so match on the <...> delimiters instead of splitting on ','
        foreach ($Match in [regex]::Matches($Link, '<([^>]+)>\s*((?:;\s*[^;,<]+)*)')) {
            $RelMatch = [regex]::Match($Match.Groups[2].Value, 'rel\s*=\s*"?([^";,]+)"?')
            if ($RelMatch.Success) {
                foreach ($Relation in ($RelMatch.Groups[1].Value -split '\s+')) {
                    if ($Relation) { $Relations[$Relation] = $Match.Groups[1].Value }
                }
            }
        }

        return $Relations

    }

    end {}

}
