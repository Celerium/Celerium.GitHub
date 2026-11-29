function Set-GitHubMigrationLfsPreference {
<#
    .SYNOPSIS
        Update Git LFS preference

    .DESCRIPTION
        The Set-GitHubMigrationLfsPreference cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/import/lfs endpoint (Update Git LFS preference)

        You can import repositories from Subversion, Mercurial, and TFS that include files larger than 100MB. This ability
        is powered by Git LFS (https://git-lfs.com).

        You can learn more about our LFS feature and working with large files on our help
        site (https://docs.github.com/repositories/working-with-files/managing-large-files).
        [!WARNING]
        Endpoint closing down notice: Due to very low levels of usage and available alternatives, this endpoint is closing down and will no longer be available from 00:00 UTC on April 12, 2024. For more details and alternatives, see the changelog (https://gh.io/source-imports-api-deprecation).

        Endpoint: PATCH /repos/{owner}/{repo}/import/lfs
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER UseLfs
        Whether to store large files during the import. 'opt_in' means large files will be stored using Git LFS. 'opt_out' means large files will be removed during the import.

        Required unless -Body is used

        Body property [ use_lfs ]

        Allowed values:
        'opt_in', 'opt_out'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubMigrationLfsPreference -Owner 'octocat' -Repo 'Hello-World' -UseLfs 'opt_in' -Body @{ key = 'value' }

        Invokes PATCH /repos/{owner}/{repo}/import/lfs

    .EXAMPLE
        Set-GitHubMigrationLfsPreference -Owner 'octocat' -Repo 'Hello-World' -Body @{ use_lfs = 'opt_in' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/set-lfs-preference
        Category: migrations / source-imports
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#update-git-lfs-preference
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Set-GitHubMigrationLfsPreference.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetMigrationLfsPreference')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('opt_in', 'opt_out')]
        [string]$UseLfs,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        Write-Warning 'The PATCH /repos/{owner}/{repo}/import/lfs endpoint is deprecated by GitHub'

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ UseLfs = 'use_lfs' }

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
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/import/lfs'
            OperationId = 'migrations/set-lfs-preference'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update Git LFS preference')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
