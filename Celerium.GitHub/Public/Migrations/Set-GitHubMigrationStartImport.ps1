function Set-GitHubMigrationStartImport {
<#
    .SYNOPSIS
        Start an import

    .DESCRIPTION
        The Set-GitHubMigrationStartImport cmdlet invokes the PUT method of the /repos/{owner}/{repo}/import endpoint (Start an import)

        Start a source import to a GitHub repository using GitHub Importer.
        Importing into a GitHub repository with GitHub Actions enabled is not supported and will
        return a status '422 Unprocessable Entity' response.
        [!WARNING]
        Endpoint closing down notice: Due to very low levels of usage and available alternatives, this endpoint is closing down and will no longer be available from 00:00 UTC on April 12, 2024. For more details and alternatives, see the changelog (https://gh.io/source-imports-api-deprecation).

        Endpoint: PUT /repos/{owner}/{repo}/import
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER VcsUrl
        The URL of the originating repository.

        Required unless -Body is used

        Body property [ vcs_url ]

    .PARAMETER Vcs
        The originating VCS type. Without this parameter, the import job will take additional time to detect the VCS type before beginning the import. This detection step will be reflected in the response.

        Allowed values:
        'subversion', 'git', 'mercurial', 'tfvc'

    .PARAMETER VcsUsername
        If authentication is required, the username to provide to 'vcs_url'.

        Body property [ vcs_username ]

    .PARAMETER VcsPassword
        If authentication is required, the password to provide to 'vcs_url'.

        Body property [ vcs_password ]

    .PARAMETER TfvcProject
        For a tfvc import, the name of the project that is being imported.

        Body property [ tfvc_project ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubMigrationStartImport -Owner 'octocat' -Repo 'Hello-World' -VcsUrl 'http://svn.example.com/svn/myproject' -Body @{ key = 'value' }

        Invokes PUT /repos/{owner}/{repo}/import

    .EXAMPLE
        Set-GitHubMigrationStartImport -Owner 'octocat' -Repo 'Hello-World' -Body @{ vcs_url = 'http://svn.example.com/svn/myproject' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/start-import
        Category: migrations / source-imports
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#start-an-import
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Set-GitHubMigrationStartImport.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'VcsPassword')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingUsernameAndPasswordParams', '')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetMigrationStartImport')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$VcsUrl,

        [ValidateSet('subversion', 'git', 'mercurial', 'tfvc')]
        [string]$Vcs,

        [string]$VcsUsername,

        [string]$VcsPassword,

        [string]$TfvcProject,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        Write-Warning 'The PUT /repos/{owner}/{repo}/import endpoint is deprecated by GitHub'

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ VcsUrl = 'vcs_url'; Vcs = 'vcs'; VcsUsername = 'vcs_username'; VcsPassword = 'vcs_password'; TfvcProject = 'tfvc_project' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/repos/{owner}/{repo}/import'
            OperationId = 'migrations/start-import'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Start an import')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
