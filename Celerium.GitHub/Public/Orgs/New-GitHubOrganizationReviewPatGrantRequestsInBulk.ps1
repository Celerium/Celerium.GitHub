function New-GitHubOrganizationReviewPatGrantRequestsInBulk {
<#
    .SYNOPSIS
        Review requests to access organization resources with fine-grained personal access tokens

    .DESCRIPTION
        The New-GitHubOrganizationReviewPatGrantRequestsInBulk cmdlet invokes the POST method of the /orgs/{org}/personal-access-token-requests endpoint (Review requests to access organization resources with fine-grained personal access tokens)

        Approves or denies multiple pending requests to access organization resources via a fine-grained personal access token.

        Only GitHub Apps can use this endpoint.

        Endpoint: POST /orgs/{org}/personal-access-token-requests
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Action
        Action to apply to the requests.

        Required unless -Body is used

        Allowed values:
        'approve', 'deny'

    .PARAMETER PatRequestIds
        Unique identifiers of the requests for access via fine-grained personal access token. Must be formed of between 1 and 100 'pat_request_id' values.

        Body property [ pat_request_ids ]

    .PARAMETER Reason
        Reason for approving or denying the requests. Max 1024 characters.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationReviewPatGrantRequestsInBulk -Org 'github' -Action 'approve' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/personal-access-token-requests

    .EXAMPLE
        New-GitHubOrganizationReviewPatGrantRequestsInBulk -Org 'github' -Body @{ action = 'approve' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/review-pat-grant-requests-in-bulk
        Category: orgs / personal-access-tokens

    .LINK
        https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-requests-to-access-organization-resources-with-fine-grained-personal-access-tokens
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationReviewPatGrantRequestsInBulk.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationReviewPatGrantRequestsInBulk')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('approve', 'deny')]
        [string]$Action,

        [long[]]$PatRequestIds,

        [string]$Reason,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Action = 'action'; PatRequestIds = 'pat_request_ids'; Reason = 'reason' }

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
            Path        = '/orgs/{org}/personal-access-token-requests'
            OperationId = 'orgs/review-pat-grant-requests-in-bulk'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Review requests to access organization resources with fine-grained personal access tokens')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
