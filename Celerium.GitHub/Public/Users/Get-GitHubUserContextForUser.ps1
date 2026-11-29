function Get-GitHubUserContextForUser {
<#
    .SYNOPSIS
        Get contextual information for a user

    .DESCRIPTION
        The Get-GitHubUserContextForUser cmdlet invokes the GET method of the /users/{username}/hovercard endpoint (Get contextual information for a user)

        Provides hovercard information. You can find out more about someone in relation to their pull requests, issues, repositories, and organizations.

        The 'subject_type' and 'subject_id' parameters provide context for the person's hovercard, which returns more information than without the parameters. For example, if you wanted to find out more about 'octocat' who owns the 'Spoon-Knife' repository, you would use a 'subject_type' value of 'repository' and a 'subject_id' value of '1300192' (the ID of the 'Spoon-Knife' repository).

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /users/{username}/hovercard
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER SubjectType
        Identifies which additional information you'd like to receive about the person's hovercard. Can be 'organization', 'repository', 'issue', 'pull_request'. Required when using 'subject_id'.

        Query parameter [ subject_type ]

        Allowed values:
        'organization', 'repository', 'issue', 'pull_request'

    .PARAMETER SubjectId
        Uses the ID for the 'subject_type' you specified. Required when using 'subject_type'.

        Query parameter [ subject_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserContextForUser -Username 'octocat'

        Invokes GET /users/{username}/hovercard

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/get-context-for-user
        Category: users / users
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-contextual-information-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserContextForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserContextForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [ValidateSet('organization', 'repository', 'issue', 'pull_request')]
        [string]$SubjectType,

        [string]$SubjectId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }
        $QueryMap = @{ SubjectType = 'subject_type'; SubjectId = 'subject_id' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users/{username}/hovercard'
            OperationId = 'users/get-context-for-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
