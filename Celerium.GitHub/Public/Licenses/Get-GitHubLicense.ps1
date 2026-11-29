function Get-GitHubLicense {
<#
    .SYNOPSIS
        Get a license

    .DESCRIPTION
        The Get-GitHubLicense cmdlet invokes the GET method of the /licenses/{license} endpoint (Get a license)

        Gets information about a specific license. For more information, see "Licensing a repository (https://docs.github.com/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository)."

        Endpoint: GET /licenses/{license}
        API version: 2026-03-10

    .PARAMETER License
        The license value of the request

        Path parameter [ license ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubLicense -License '<license>'

        Invokes GET /licenses/{license}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: licenses/get
        Category: licenses / licenses

    .LINK
        https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-a-license
        https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicense.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHLicense')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$License,

        [string]$Accept
    )

    process {

        $PathMap = @{ License = 'license' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/licenses/{license}'
            OperationId = 'licenses/get'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
