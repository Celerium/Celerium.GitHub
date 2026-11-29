function Set-GitHubDependabotRepositoryAccessForEnterprise {
<#
    .SYNOPSIS
        Updates Dependabot's repository access list for an enterprise

    .DESCRIPTION
        The Set-GitHubDependabotRepositoryAccessForEnterprise cmdlet invokes the PATCH method of the /enterprises/{enterprise}/dependabot/repository-access endpoint (Updates Dependabot's repository access list for an enterprise)

        Updates repositories according to the list of repositories that enterprise admins have given Dependabot access to when they've updated dependencies across organizations in the enterprise.

        The authenticated user must be an enterprise owner to use this endpoint.

        Example request body:

        {
        "repository_ids_to_add": [123, 456],
        "repository_ids_to_remove": [789]
        }

        Endpoint: PATCH /enterprises/{enterprise}/dependabot/repository-access
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER RepositoryIdsToAdd
        List of repository IDs to add.

        Body property [ repository_ids_to_add ]

    .PARAMETER RepositoryIdsToRemove
        List of repository IDs to remove.

        Body property [ repository_ids_to_remove ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubDependabotRepositoryAccessForEnterprise -Enterprise '<enterprise>'

        Invokes PATCH /enterprises/{enterprise}/dependabot/repository-access

    .EXAMPLE
        Set-GitHubDependabotRepositoryAccessForEnterprise -Enterprise '<enterprise>' -Body @{ repository_ids_to_add = 1, 2 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/update-repository-access-for-enterprise
        Category: dependabot / repository-access
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#updates-dependabots-repository-access-list-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryAccessForEnterprise.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetDependabotRepositoryAccessForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [long[]]$RepositoryIdsToAdd,

        [long[]]$RepositoryIdsToRemove,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }
        $BodyMap = @{ RepositoryIdsToAdd = 'repository_ids_to_add'; RepositoryIdsToRemove = 'repository_ids_to_remove' }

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
            Path        = '/enterprises/{enterprise}/dependabot/repository-access'
            OperationId = 'dependabot/update-repository-access-for-enterprise'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Updates Dependabot''s repository access list for an enterprise')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
