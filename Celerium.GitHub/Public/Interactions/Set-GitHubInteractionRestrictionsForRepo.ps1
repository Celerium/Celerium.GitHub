function Set-GitHubInteractionRestrictionsForRepo {
<#
    .SYNOPSIS
        Set interaction restrictions for a repository

    .DESCRIPTION
        The Set-GitHubInteractionRestrictionsForRepo cmdlet invokes the PUT method of the /repos/{owner}/{repo}/interaction-limits endpoint (Set interaction restrictions for a repository)

        Temporarily restricts interactions to a certain type of GitHub user within the given repository. You must have owner or admin access to set these restrictions. If an interaction limit is set for the user or organization that owns this repository, you will receive a '409 Conflict' response and will not be able to use this endpoint to change the interaction limit for a single repository.

        Endpoint: PUT /repos/{owner}/{repo}/interaction-limits
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Limit
        The type of GitHub user that can comment, open issues, or create pull requests while the interaction limit is in effect.

        Required unless -Body is used

        Allowed values:
        'existing_users', 'contributors_only', 'collaborators_only'

    .PARAMETER Expiry
        The duration of the interaction restriction. Default: 'one_day'.

        Allowed values:
        'one_day', 'three_days', 'one_week', 'one_month', 'six_months'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubInteractionRestrictionsForRepo -Owner 'octocat' -Repo 'Hello-World' -Limit 'existing_users' -Body @{ key = 'value' }

        Invokes PUT /repos/{owner}/{repo}/interaction-limits

    .EXAMPLE
        Set-GitHubInteractionRestrictionsForRepo -Owner 'octocat' -Repo 'Hello-World' -Body @{ limit = 'existing_users' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/set-restrictions-for-repo
        Category: interactions / repos

    .LINK
        https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#set-interaction-restrictions-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionRestrictionsForRepo.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetInteractionRestrictionsForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('existing_users', 'contributors_only', 'collaborators_only')]
        [string]$Limit,

        [ValidateSet('one_day', 'three_days', 'one_week', 'one_month', 'six_months')]
        [string]$Expiry,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Limit = 'limit'; Expiry = 'expiry' }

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
            Method      = 'PUT'
            Path        = '/repos/{owner}/{repo}/interaction-limits'
            OperationId = 'interactions/set-restrictions-for-repo'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set interaction restrictions for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
