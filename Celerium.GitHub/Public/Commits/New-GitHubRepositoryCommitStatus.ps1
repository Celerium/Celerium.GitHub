function New-GitHubRepositoryCommitStatus {
<#
    .SYNOPSIS
        Create a commit status

    .DESCRIPTION
        The New-GitHubRepositoryCommitStatus cmdlet invokes the POST method of the /repos/{owner}/{repo}/statuses/{sha} endpoint (Create a commit status)

        Users with push access in a repository can create commit statuses for a given SHA.

        Note: there is a limit of 1000 statuses per 'sha' and 'context' within a repository. Attempts to create more than 1000 statuses will result in a validation error.

        Endpoint: POST /repos/{owner}/{repo}/statuses/{sha}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Sha
        The sha value of the request

        Path parameter [ sha ]

    .PARAMETER State
        The state of the status.

        Required unless -Body is used

        Allowed values:
        'error', 'failure', 'pending', 'success'

    .PARAMETER TargetUrl
        The target URL to associate with this status. This URL will be linked from the GitHub UI to allow users to easily see the source of the status.
        For example, if your continuous integration system is posting build status, you would want to provide the deep link for the build output for this specific SHA:
        'http://ci.example.com/user/repo/build/sha'

        Body property [ target_url ]

    .PARAMETER Description
        A short description of the status.

    .PARAMETER Context
        A string label to differentiate this status from the status of other systems. This field is case-insensitive.

        Default value: default

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryCommitStatus -Owner 'octocat' -Repo 'Hello-World' -Sha '<sha>' -State 'error' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/statuses/{sha}

    .EXAMPLE
        New-GitHubRepositoryCommitStatus -Owner 'octocat' -Repo 'Hello-World' -Sha '<sha>' -Body @{ state = 'error' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-commit-status
        Category: commits / statuses

    .LINK
        https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#create-a-commit-status
        https://celerium.github.io/Celerium.GitHub/site/Commits/New-GitHubRepositoryCommitStatus.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryCommitStatus')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Sha,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('error', 'failure', 'pending', 'success')]
        [string]$State,

        [string]$TargetUrl,

        [string]$Description,

        [string]$Context,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Sha = 'sha' }
        $BodyMap = @{ State = 'state'; TargetUrl = 'target_url'; Description = 'description'; Context = 'context' }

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
            Path        = '/repos/{owner}/{repo}/statuses/{sha}'
            OperationId = 'repos/create-commit-status'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a commit status')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
