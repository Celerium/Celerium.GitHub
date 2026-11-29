function Add-GitHubBaseUri {
<#
    .SYNOPSIS
        Sets the base uri of the GitHub API

    .DESCRIPTION
        The Add-GitHubBaseUri function sets the base uri that every request is sent to. The default is
        https://api.github.com

        For GitHub Enterprise Server use the api url of the server, for example https://github.example.com/api/v3
        (the path is kept, a trailing slash is removed). When the path ends in /api/v3 & -UploadUri is not used
        the upload uri becomes https://github.example.com/api/uploads

        For GitHub Enterprise Cloud with data residency use https://api.<subdomain>.ghe.com

        Only absolute https uris without a query or fragment are accepted

    .PARAMETER BaseUri
        Base uri of the API

    .PARAMETER UploadUri
        Uri used for release asset uploads

        Defaults to https://uploads.github.com (or the derived GitHub Enterprise Server upload uri)

    .EXAMPLE
        Add-GitHubBaseUri -BaseUri 'https://github.example.com/api/v3'

        Sets the base uri for a GitHub Enterprise Server

    .EXAMPLE
        'https://api.octocorp.ghe.com' | Add-GitHubBaseUri -UploadUri 'https://uploads.octocorp.ghe.com'

        The base uri is passed in from the pipeline

    .NOTES
        Aliases: Get-GHAddBaseUri

        The tokens are only sent to the host of the base uri & the upload uri

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Add-GitHubBaseUri.html
#>

    [CmdletBinding()]
    [Alias('Get-GHAddBaseUri')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri,

        [Parameter(Mandatory = $false)]
        [string]$UploadUri
    )

    begin {

        $ConvertUri = {
            param([string]$Value, [string]$Label)

            $Parsed = $null
            if (-not [System.Uri]::TryCreate($Value.Trim(), [System.UriKind]::Absolute, [ref]$Parsed) -or $Parsed.Scheme -ne 'https' -or $Parsed.Query -or $Parsed.Fragment -or -not $Parsed.Host) {
                throw "The $Label [ $Value ] is not valid. It must be an absolute https uri without a query or fragment, for example https://api.github.com"
            }

            return ($Parsed.GetLeftPart([System.UriPartial]::Path)).TrimEnd('/')
        }

    }

    process {

        $NewBaseUri = & $ConvertUri $BaseUri 'base uri'

        if ($UploadUri) {
            $NewUploadUri = & $ConvertUri $UploadUri 'upload uri'
        }
        elseif ($NewBaseUri -match '^(https://[^/]+)/api/v3$') {
            $NewUploadUri = "$($Matches[1])/api/uploads"
        }
        else {
            $NewUploadUri = $Script:GitHubModuleUploadUri
        }

        $Script:GitHubModuleBaseUri     = $NewBaseUri
        $Script:GitHubModuleUploadUri   = $NewUploadUri

        Write-Verbose "The base uri is [ $NewBaseUri ] & the upload uri is [ $NewUploadUri ]"

    }

    end {}

}
