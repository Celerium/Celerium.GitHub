function Set-GitHubInteractionPullRequestCreationCapForRepo {
<#
    .SYNOPSIS
        Update pull request creation cap for a repository

    .DESCRIPTION
        The Set-GitHubInteractionPullRequestCreationCapForRepo cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap endpoint (Update pull request creation cap for a repository)

        Updates the pull request creation cap for a repository. The cap limits the number
        of open pull requests a user can have at one time.

        Only users with admin access to the repository can configure the cap.

        Endpoint: PATCH /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Enabled
        Whether the pull request creation cap is enabled

        Required unless -Body is used

    .PARAMETER MaxOpenPullRequests
        The maximum number of open pull requests a user can have at one time

        Body property [ max_open_pull_requests ]

    .PARAMETER IncludeDrafts
        Whether draft pull requests count toward the pull request creation cap

        Body property [ include_drafts ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubInteractionPullRequestCreationCapForRepo -Owner 'octocat' -Repo 'Hello-World' -Enabled -Body @{ key = 'value' }

        Invokes PATCH /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap

    .EXAMPLE
        Set-GitHubInteractionPullRequestCreationCapForRepo -Owner 'octocat' -Repo 'Hello-World' -Body @{ enabled = $true }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/update-pull-request-creation-cap-for-repo
        Category: interactions / repos

    .LINK
        https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#update-pull-request-creation-cap-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionPullRequestCreationCapForRepo.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetInteractionPullRequestCreationCapForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$Enabled,

        [long]$MaxOpenPullRequests,

        [switch]$IncludeDrafts,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Enabled = 'enabled'; MaxOpenPullRequests = 'max_open_pull_requests'; IncludeDrafts = 'include_drafts' }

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
            Path        = '/repos/{owner}/{repo}/interaction-limits/pulls/creation-cap'
            OperationId = 'interactions/update-pull-request-creation-cap-for-repo'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update pull request creation cap for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
