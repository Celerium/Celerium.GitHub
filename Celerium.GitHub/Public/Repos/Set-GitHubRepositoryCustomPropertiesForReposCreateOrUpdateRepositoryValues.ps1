function Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues {
<#
    .SYNOPSIS
        Create or update custom property values for a repository

    .DESCRIPTION
        The Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/properties/values endpoint (Create or update custom property values for a repository)

        Create new or update existing custom property values for a repository.
        Using a value of 'null' for a custom property will remove or 'unset' the property value from the repository.

        Repository admins and other users with the repository-level "edit custom property values" fine-grained permission can use this endpoint.

        Endpoint: PATCH /repos/{owner}/{repo}/properties/values
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Properties
        A list of custom property names and associated values to apply to the repositories.

        Required unless -Body is used

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues -Owner 'octocat' -Repo 'Hello-World' -Properties @(@{ key = 'value' }) -Body @{ key = 'value' }

        Invokes PATCH /repos/{owner}/{repo}/properties/values

    .EXAMPLE
        Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues -Owner 'octocat' -Repo 'Hello-World' -Body @{ properties = @(@{ key = 'value' }) }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/custom-properties-for-repos-create-or-update-repository-values
        Category: repos / custom-properties

    .LINK
        https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object[]]$Properties,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Properties = 'properties' }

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
            Path        = '/repos/{owner}/{repo}/properties/values'
            OperationId = 'repos/custom-properties-for-repos-create-or-update-repository-values'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Create or update custom property values for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
