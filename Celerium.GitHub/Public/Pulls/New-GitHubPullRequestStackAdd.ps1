function New-GitHubPullRequestStackAdd {
<#
    .SYNOPSIS
        Add pull requests to a pull request stack

    .DESCRIPTION
        The New-GitHubPullRequestStackAdd cmdlet invokes the POST method of the /repos/{owner}/{repo}/stacks/{stack_number}/add endpoint (Add pull requests to a pull request stack)

        Appends an ordered list of pull request numbers onto the top of an existing
        stack. Provide only the pull requests you want to add, from the current top of
        the stack upward. The first new pull request's base ref must match the current
        top pull request's head ref.

        Endpoint: POST /repos/{owner}/{repo}/stacks/{stack_number}/add
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER StackNumber
        The number that identifies the pull request stack.

        Path parameter [ stack_number ]

    .PARAMETER PullRequests
        An ordered list of pull request numbers to append to the stack, from the current top upward.

        Required unless -Body is used

        Body property [ pull_requests ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubPullRequestStackAdd -Owner 'octocat' -Repo 'Hello-World' -StackNumber 1 -PullRequests 1, 2 -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/stacks/{stack_number}/add

    .EXAMPLE
        New-GitHubPullRequestStackAdd -Owner 'octocat' -Repo 'Hello-World' -StackNumber 1 -Body @{ pull_requests = 1, 2 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pull-request-stacks/add
        Category: pulls / stacks

    .LINK
        https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#add-pull-requests-to-a-pull-request-stack
        https://celerium.github.io/Celerium.GitHub/site/Pulls/New-GitHubPullRequestStackAdd.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewPullRequestStackAdd')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$StackNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long[]]$PullRequests,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; StackNumber = 'stack_number' }
        $BodyMap = @{ PullRequests = 'pull_requests' }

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
            Path        = '/repos/{owner}/{repo}/stacks/{stack_number}/add'
            OperationId = 'pull-request-stacks/add'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add pull requests to a pull request stack')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
