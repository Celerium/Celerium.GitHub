function Set-GitHubInteractionPullRequestBypassListForRepo {
<#
    .SYNOPSIS
        Add users to the pull request creation cap bypass list for a repository

    .DESCRIPTION
        The Set-GitHubInteractionPullRequestBypassListForRepo cmdlet invokes the PUT method of the /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list endpoint (Add users to the pull request creation cap bypass list for a repository)

        Adds users to the pull request creation cap bypass list for a repository.
        Users on this list can create pull requests regardless of any configured
        pull request creation cap.

        Only users with maintainer permissions can modify the bypass list.
        You can add a maximum of 100 users per request.
        The bypass list can only hold a maximum of 100 users.

        Endpoint: PUT /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Users
        A list of user logins to add or remove from the bypass list.

        Required unless -Body is used

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubInteractionPullRequestBypassListForRepo -Owner 'octocat' -Repo 'Hello-World' -Users 'value1', 'value2' -Body @{ key = 'value' }

        Invokes PUT /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list

    .EXAMPLE
        Set-GitHubInteractionPullRequestBypassListForRepo -Owner 'octocat' -Repo 'Hello-World' -Body @{ users = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/set-pull-request-bypass-list-for-repo
        Category: interactions / repos

    .LINK
        https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#add-users-to-the-pull-request-creation-cap-bypass-list-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionPullRequestBypassListForRepo.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetInteractionPullRequestBypassListForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$Users,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Users = 'users' }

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
            Path        = '/repos/{owner}/{repo}/interaction-limits/pulls/bypass-list'
            OperationId = 'interactions/set-pull-request-bypass-list-for-repo'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Add users to the pull request creation cap bypass list for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
