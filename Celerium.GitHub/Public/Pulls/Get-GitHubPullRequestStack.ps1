function Get-GitHubPullRequestStack {
<#
    .SYNOPSIS
        Get a pull request stack

    .DESCRIPTION
        The Get-GitHubPullRequestStack cmdlet invokes the GET method of the /repos/{owner}/{repo}/stacks/{stack_number} endpoint (Get a pull request stack)

        Gets a pull request stack by providing its stack number.

        Endpoint: GET /repos/{owner}/{repo}/stacks/{stack_number}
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPullRequestStack -Owner 'octocat' -Repo 'Hello-World' -StackNumber 1

        Invokes GET /repos/{owner}/{repo}/stacks/{stack_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pull-request-stacks/get
        Category: pulls / stacks

    .LINK
        https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#get-a-pull-request-stack
        https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestStack.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPullRequestStack')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$StackNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; StackNumber = 'stack_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/stacks/{stack_number}'
            OperationId = 'pull-request-stacks/get'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
