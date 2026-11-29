function Set-GitHubMigrationMapCommitAuthor {
<#
    .SYNOPSIS
        Map a commit author

    .DESCRIPTION
        The Set-GitHubMigrationMapCommitAuthor cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/import/authors/{author_id} endpoint (Map a commit author)

        Update an author's identity for the import. Your application can continue updating authors any time before you push
        new commits to the repository.
        [!WARNING]
        Endpoint closing down notice: Due to very low levels of usage and available alternatives, this endpoint is closing down and will no longer be available from 00:00 UTC on April 12, 2024. For more details and alternatives, see the changelog (https://gh.io/source-imports-api-deprecation).

        Endpoint: PATCH /repos/{owner}/{repo}/import/authors/{author_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER AuthorId
        The author_id value of the request

        Path parameter [ author_id ]

    .PARAMETER Email
        The new Git author email.

    .PARAMETER Name
        The new Git author name.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubMigrationMapCommitAuthor -Owner 'octocat' -Repo 'Hello-World' -AuthorId 1

        Invokes PATCH /repos/{owner}/{repo}/import/authors/{author_id}

    .EXAMPLE
        Set-GitHubMigrationMapCommitAuthor -Owner 'octocat' -Repo 'Hello-World' -AuthorId 1 -Body @{ email = 'hubot@github.com' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/map-commit-author
        Category: migrations / source-imports
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#map-a-commit-author
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Set-GitHubMigrationMapCommitAuthor.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetMigrationMapCommitAuthor')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AuthorId,

        [string]$Email,

        [string]$Name,

        [object]$Body,

        [string]$Accept
    )

    process {

        Write-Warning 'The PATCH /repos/{owner}/{repo}/import/authors/{author_id} endpoint is deprecated by GitHub'

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AuthorId = 'author_id' }
        $BodyMap = @{ Email = 'email'; Name = 'name' }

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
            Path        = '/repos/{owner}/{repo}/import/authors/{author_id}'
            OperationId = 'migrations/map-commit-author'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Map a commit author')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
