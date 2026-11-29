function Get-GitHubCodespaceMachinesForAuthenticatedUser {
<#
    .SYNOPSIS
        List machine types for a codespace

    .DESCRIPTION
        The Get-GitHubCodespaceMachinesForAuthenticatedUser cmdlet invokes the GET method of the /user/codespaces/{codespace_name}/machines endpoint (List machine types for a codespace)

        List the machine types a codespace can transition to use.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: GET /user/codespaces/{codespace_name}/machines
        API version: 2026-03-10

    .PARAMETER CodespaceName
        The name of the codespace.

        Path parameter [ codespace_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespaceMachinesForAuthenticatedUser -CodespaceName '<codespace_name>'

        Invokes GET /user/codespaces/{codespace_name}/machines

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/codespace-machines-for-authenticated-user
        Category: codespaces / machines
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/machines?apiVersion=2026-03-10#list-machine-types-for-a-codespace
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceMachinesForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespaceMachinesForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$CodespaceName,

        [string]$Accept
    )

    process {

        $PathMap = @{ CodespaceName = 'codespace_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/codespaces/{codespace_name}/machines'
            OperationId = 'codespaces/codespace-machines-for-authenticated-user'
            PathParameters = $PathValues
            PaginationProperty = 'machines'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
