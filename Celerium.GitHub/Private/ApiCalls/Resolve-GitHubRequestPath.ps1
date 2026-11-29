function Resolve-GitHubRequestPath {
<#
    .SYNOPSIS
        Replaces the {placeholders} in an API path template

    .DESCRIPTION
        The Resolve-GitHubRequestPath function substitutes every {name} in a path template such as
        '/repos/{owner}/{repo}' with the matching value from -PathParameters

        Values are escaped per segment (split on '/', each part escaped with [Uri]::EscapeDataString, re-joined
        with '/') so parameters that legitimately contain slashes such as {path} or {ref} work

        An error is thrown when a placeholder has no value

    .PARAMETER Path
        Path template

    .PARAMETER PathParameters
        Hashtable of values, keys are the names used in the template ('owner')

    .EXAMPLE
        Resolve-GitHubRequestPath -Path '/repos/{owner}/{repo}/contents/{path}' -PathParameters @{ owner = 'octocat'; repo = 'Hello World'; path = 'docs/a b.md' }

        Returns: /repos/octocat/Hello%20World/contents/docs/a%20b.md

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [CmdletBinding()]
    [OutputType([string])]
    param (
        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter(Mandatory = $false)]
        [hashtable]$PathParameters = @{}
    )

    begin {}

    process {

        $Resolved = $Path

        foreach ($Match in [regex]::Matches($Path, '\{([^{}/]+)\}')) {

            $Name = $Match.Groups[1].Value

            if (-not $PathParameters.ContainsKey($Name) -or $null -eq $PathParameters[$Name] -or [string]$PathParameters[$Name] -eq '') {
                throw "The path [ $Path ] requires a value for the path parameter [ $Name ]"
            }

            $Segments = ([string]$PathParameters[$Name]) -split '/' | ForEach-Object { [System.Uri]::EscapeDataString($_) }
            $Resolved = $Resolved.Replace($Match.Value, ($Segments -join '/'))

        }

        return $Resolved

    }

    end {}

}
