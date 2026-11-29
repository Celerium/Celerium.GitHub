function Get-GitHubCodespaceExportDetailsForAuthenticatedUser {
<#
    .SYNOPSIS
        Get details about a codespace export

    .DESCRIPTION
        The Get-GitHubCodespaceExportDetailsForAuthenticatedUser cmdlet invokes the GET method of the /user/codespaces/{codespace_name}/exports/{export_id} endpoint (Get details about a codespace export)

        Gets information about an export of a codespace.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: GET /user/codespaces/{codespace_name}/exports/{export_id}
        API version: 2026-03-10

    .PARAMETER CodespaceName
        The name of the codespace.

        Path parameter [ codespace_name ]

    .PARAMETER ExportId
        The ID of the export operation, or 'latest'. Currently only 'latest' is currently supported.

        Path parameter [ export_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespaceExportDetailsForAuthenticatedUser -CodespaceName '<codespace_name>' -ExportId '<export_id>'

        Invokes GET /user/codespaces/{codespace_name}/exports/{export_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/get-export-details-for-authenticated-user
        Category: codespaces / codespaces
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-details-about-a-codespace-export
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceExportDetailsForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespaceExportDetailsForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$CodespaceName,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$ExportId,

        [string]$Accept
    )

    process {

        $PathMap = @{ CodespaceName = 'codespace_name'; ExportId = 'export_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/codespaces/{codespace_name}/exports/{export_id}'
            OperationId = 'codespaces/get-export-details-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
