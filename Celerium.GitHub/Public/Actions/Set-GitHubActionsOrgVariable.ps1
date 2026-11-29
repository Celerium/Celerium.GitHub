function Set-GitHubActionsOrgVariable {
<#
    .SYNOPSIS
        Update an organization variable

    .DESCRIPTION
        The Set-GitHubActionsOrgVariable cmdlet invokes the PATCH method of the /orgs/{org}/actions/variables/{name} endpoint (Update an organization variable)

        Updates an organization variable that you can reference in a GitHub Actions workflow.

        Authenticated users must have collaborator access to a repository to create, update, or read variables.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint. If the repository is private, the 'repo' scope is also required.

        Endpoint: PATCH /orgs/{org}/actions/variables/{name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the variable.

        Path parameter [ name ]

    .PARAMETER BodyName
        The name of the variable.

        Body property [ name ]

    .PARAMETER Value
        The value of the variable.

    .PARAMETER Visibility
        The type of repositories in the organization that can access the variable. 'selected' means only the repositories specified by 'selected_repository_ids' can access the variable.

        Allowed values:
        'all', 'private', 'selected'

    .PARAMETER SelectedRepositoryIds
        An array of repository ids that can access the organization variable. You can only provide a list of repository ids when the 'visibility' is set to 'selected'.

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsOrgVariable -Org 'github' -Name '<name>'

        Invokes PATCH /orgs/{org}/actions/variables/{name}

    .EXAMPLE
        Set-GitHubActionsOrgVariable -Org 'github' -Name '<name>' -Body @{ name = 'USERNAME' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/update-org-variable
        Category: actions / variables

    .LINK
        https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#update-an-organization-variable
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsOrgVariable.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsOrgVariable')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$BodyName,

        [string]$Value,

        [ValidateSet('all', 'private', 'selected')]
        [string]$Visibility,

        [long[]]$SelectedRepositoryIds,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Name = 'name' }
        $BodyMap = @{ BodyName = 'name'; Value = 'value'; Visibility = 'visibility'; SelectedRepositoryIds = 'selected_repository_ids' }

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
            Path        = '/orgs/{org}/actions/variables/{name}'
            OperationId = 'actions/update-org-variable'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update an organization variable')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
