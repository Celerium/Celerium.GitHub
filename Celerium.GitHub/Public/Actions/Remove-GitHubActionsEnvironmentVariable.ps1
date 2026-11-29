function Remove-GitHubActionsEnvironmentVariable {
<#
    .SYNOPSIS
        Delete an environment variable

    .DESCRIPTION
        The Remove-GitHubActionsEnvironmentVariable cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/environments/{environment_name}/variables/{name} endpoint (Delete an environment variable)

        Deletes an environment variable using the variable name.

        Authenticated users must have collaborator access to a repository to create, update, or read variables.

        OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: DELETE /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER EnvironmentName
        The name of the environment. The name must be URL encoded. For example, any slashes in the name must be replaced with '%2F'.

        Path parameter [ environment_name ]

    .PARAMETER Name
        The name of the variable.

        Path parameter [ name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubActionsEnvironmentVariable -Owner 'octocat' -Repo 'Hello-World' -EnvironmentName '<environment_name>' -Name '<name>'

        Invokes DELETE /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/delete-environment-variable
        Category: actions / variables

    .LINK
        https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#delete-an-environment-variable
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsEnvironmentVariable.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsEnvironmentVariable')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$EnvironmentName,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; EnvironmentName = 'environment_name'; Name = 'name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/environments/{environment_name}/variables/{name}'
            OperationId = 'actions/delete-environment-variable'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an environment variable')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
