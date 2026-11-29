function Get-GitHubActionsOrgActionsPolicy {
<#
    .SYNOPSIS
        Get an organization Actions policy

    .DESCRIPTION
        The Get-GitHubActionsOrgActionsPolicy cmdlet invokes the GET method of the /orgs/{org}/actions/policies/{policy_id} endpoint (Get an organization Actions policy)

        Get a specific Actions policy for an organization.

        Endpoint: GET /orgs/{org}/actions/policies/{policy_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PolicyId
        The ID of the policy.

        Path parameter [ policy_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsOrgActionsPolicy -Org 'github' -PolicyId 1

        Invokes GET /orgs/{org}/actions/policies/{policy_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-org-actions-policy
        Category: actions / policies

    .LINK
        https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#get-an-organization-actions-policy
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsOrgActionsPolicy.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsOrgActionsPolicy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$PolicyId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; PolicyId = 'policy_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/actions/policies/{policy_id}'
            OperationId = 'actions/get-org-actions-policy'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
