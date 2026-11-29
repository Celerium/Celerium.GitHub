function Get-GitHubInteractionPullRequestCreationCapForOrg {
<#
    .SYNOPSIS
        Get pull request creation cap for an org

    .DESCRIPTION
        The Get-GitHubInteractionPullRequestCreationCapForOrg cmdlet invokes the GET method of the /orgs/{org}/interaction-limits/pulls/creation-cap endpoint (Get pull request creation cap for an org)

        Gets the pull request creation cap configuration for an organization.
        The cap limits the total number of open pull requests a user can have across all public
        repositories in the organization at one time.

        Only users with admin access to the organization can view the cap configuration.

        Endpoint: GET /orgs/{org}/interaction-limits/pulls/creation-cap
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubInteractionPullRequestCreationCapForOrg -Org 'github'

        Invokes GET /orgs/{org}/interaction-limits/pulls/creation-cap

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/get-pull-request-creation-cap-for-org
        Category: interactions / orgs

    .LINK
        https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-pull-request-creation-cap-for-an-org
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestCreationCapForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHInteractionPullRequestCreationCapForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/interaction-limits/pulls/creation-cap'
            OperationId = 'interactions/get-pull-request-creation-cap-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
