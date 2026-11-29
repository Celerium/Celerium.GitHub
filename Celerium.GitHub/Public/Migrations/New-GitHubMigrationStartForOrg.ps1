function New-GitHubMigrationStartForOrg {
<#
    .SYNOPSIS
        Start an organization migration

    .DESCRIPTION
        The New-GitHubMigrationStartForOrg cmdlet invokes the POST method of the /orgs/{org}/migrations endpoint (Start an organization migration)

        Initiates the generation of a migration archive.

        Endpoint: POST /orgs/{org}/migrations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Repositories
        A list of arrays indicating which repositories should be migrated.

        Required unless -Body is used

    .PARAMETER LockRepositories
        Indicates whether repositories should be locked (to prevent manipulation) while migrating data.

        Body property [ lock_repositories ]

    .PARAMETER ExcludeMetadata
        Indicates whether metadata should be excluded and only git source should be included for the migration.

        Body property [ exclude_metadata ]

    .PARAMETER ExcludeGitData
        Indicates whether the repository git data should be excluded from the migration.

        Body property [ exclude_git_data ]

    .PARAMETER ExcludeAttachments
        Indicates whether attachments should be excluded from the migration (to reduce migration archive file size).

        Body property [ exclude_attachments ]

    .PARAMETER ExcludeReleases
        Indicates whether releases should be excluded from the migration (to reduce migration archive file size).

        Body property [ exclude_releases ]

    .PARAMETER ExcludeOwnerProjects
        Indicates whether projects owned by the organization or users should be excluded. from the migration.

        Body property [ exclude_owner_projects ]

    .PARAMETER OrgMetadataOnly
        Indicates whether this should only include organization metadata (repositories array should be empty and will ignore other flags).

        Body property [ org_metadata_only ]

    .PARAMETER Exclude
        Exclude related items from being returned in the response in order to improve performance of the request.

        Allowed values:
        'repositories'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubMigrationStartForOrg -Org 'github' -Repositories 'value1', 'value2' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/migrations

    .EXAMPLE
        New-GitHubMigrationStartForOrg -Org 'github' -Body @{ repositories = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/start-for-org
        Category: migrations / orgs
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#start-an-organization-migration
        https://celerium.github.io/Celerium.GitHub/site/Migrations/New-GitHubMigrationStartForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewMigrationStartForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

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

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Repositories = 'repositories'; LockRepositories = 'lock_repositories'; ExcludeMetadata = 'exclude_metadata'; ExcludeGitData = 'exclude_git_data'; ExcludeAttachments = 'exclude_attachments'; ExcludeReleases = 'exclude_releases'; ExcludeOwnerProjects = 'exclude_owner_projects'; OrgMetadataOnly = 'org_metadata_only'; Exclude = 'exclude' }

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
            Method      = 'POST'
            Path        = '/orgs/{org}/migrations'
            OperationId = 'migrations/start-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Start an organization migration')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
