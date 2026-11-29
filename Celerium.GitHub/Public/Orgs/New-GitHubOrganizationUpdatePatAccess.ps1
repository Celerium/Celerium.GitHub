function New-GitHubOrganizationUpdatePatAccess {
<#
    .SYNOPSIS
        Update the access a fine-grained personal access token has to organization resources

    .DESCRIPTION
        The New-GitHubOrganizationUpdatePatAccess cmdlet invokes the POST method of the /orgs/{org}/personal-access-tokens/{pat_id} endpoint (Update the access a fine-grained personal access token has to organization resources)

        Updates the access an organization member has to organization resources via a fine-grained personal access token. Limited to revoking the token's existing access. Limited to revoking a token's existing access.

        Only GitHub Apps can use this endpoint.

        Endpoint: POST /orgs/{org}/personal-access-tokens/{pat_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PatId
        The unique identifier of the fine-grained personal access token.

        Path parameter [ pat_id ]

    .PARAMETER Action
        Action to apply to the fine-grained personal access token.

        Required unless -Body is used

        Allowed values:
        'revoke'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationUpdatePatAccess -Org 'github' -PatId 1 -Action r -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/personal-access-tokens/{pat_id}

    .EXAMPLE
        New-GitHubOrganizationUpdatePatAccess -Org 'github' -PatId 1 -Body @{ action = r }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/update-pat-access
        Category: orgs / personal-access-tokens

    .LINK
        https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#update-the-access-a-fine-grained-personal-access-token-has-to-organization-resources
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationUpdatePatAccess.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationUpdatePatAccess')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$PatId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('revoke')]
        [string]$Action,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; PatId = 'pat_id' }
        $BodyMap = @{ Action = 'action' }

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
            Path        = '/orgs/{org}/personal-access-tokens/{pat_id}'
            OperationId = 'orgs/update-pat-access'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Update the access a fine-grained personal access token has to organization resources')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
