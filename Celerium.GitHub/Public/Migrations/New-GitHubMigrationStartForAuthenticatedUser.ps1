function New-GitHubMigrationStartForAuthenticatedUser {
<#
    .SYNOPSIS
        Start a user migration

    .DESCRIPTION
        The New-GitHubMigrationStartForAuthenticatedUser cmdlet invokes the POST method of the /user/migrations endpoint (Start a user migration)

        Initiates the generation of a user migration archive.

        Endpoint: POST /user/migrations
        API version: 2026-03-10

    .PARAMETER Repositories
        The repositories value of the request

        Required unless -Body is used

    .PARAMETER LockRepositories
        Lock the repositories being migrated at the start of the migration

        Body property [ lock_repositories ]

    .PARAMETER ExcludeMetadata
        Indicates whether metadata should be excluded and only git source should be included for the migration.

        Body property [ exclude_metadata ]

    .PARAMETER ExcludeGitData
        Indicates whether the repository git data should be excluded from the migration.

        Body property [ exclude_git_data ]

    .PARAMETER ExcludeAttachments
        Do not include attachments in the migration

        Body property [ exclude_attachments ]

    .PARAMETER ExcludeReleases
        Do not include releases in the migration

        Body property [ exclude_releases ]

    .PARAMETER ExcludeOwnerProjects
        Indicates whether projects owned by the organization or users should be excluded.

        Body property [ exclude_owner_projects ]

    .PARAMETER OrgMetadataOnly
        Indicates whether this should only include organization metadata (repositories array should be empty and will ignore other flags).

        Body property [ org_metadata_only ]

    .PARAMETER Exclude
        Exclude attributes from the API response to improve performance

        Allowed values:
        'repositories'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubMigrationStartForAuthenticatedUser -Repositories 'value1', 'value2' -Body @{ key = 'value' }

        Invokes POST /user/migrations

    .EXAMPLE
        New-GitHubMigrationStartForAuthenticatedUser -Body @{ repositories = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/start-for-authenticated-user
        Category: migrations / users
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#start-a-user-migration
        https://celerium.github.io/Celerium.GitHub/site/Migrations/New-GitHubMigrationStartForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewMigrationStartForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$Repositories,

        [switch]$LockRepositories,

        [switch]$ExcludeMetadata,

        [switch]$ExcludeGitData,

        [switch]$ExcludeAttachments,

        [switch]$ExcludeReleases,

        [switch]$ExcludeOwnerProjects,

        [switch]$OrgMetadataOnly,

        [ValidateSet('repositories')]
        [string[]]$Exclude,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Repositories = 'repositories'; LockRepositories = 'lock_repositories'; ExcludeMetadata = 'exclude_metadata'; ExcludeGitData = 'exclude_git_data'; ExcludeAttachments = 'exclude_attachments'; ExcludeReleases = 'exclude_releases'; ExcludeOwnerProjects = 'exclude_owner_projects'; OrgMetadataOnly = 'org_metadata_only'; Exclude = 'exclude' }

        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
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
            Method      = 'POST'
            Path        = '/user/migrations'
            OperationId = 'migrations/start-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Start a user migration')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
