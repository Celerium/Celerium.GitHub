function Get-GitHubDependabotAlert {
<#
    .SYNOPSIS
        Get a Dependabot alert

    .DESCRIPTION
        The Get-GitHubDependabotAlert cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependabot/alerts/{alert_number} endpoint (Get a Dependabot alert)

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Endpoint: GET /repos/{owner}/{repo}/dependabot/alerts/{alert_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER AlertNumber
        The number that identifies a Dependabot alert in its repository.
        You can find this at the end of the URL for a Dependabot alert within GitHub,
        or in 'number' fields in the response from the
        'GET /repos/{owner}/{repo}/dependabot/alerts' operation.

        Path parameter [ alert_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubDependabotAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1

        Invokes GET /repos/{owner}/{repo}/dependabot/alerts/{alert_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/get-alert
        Category: dependabot / alerts

    .LINK
        https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#get-a-dependabot-alert
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotAlert.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependabotAlert')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AlertNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AlertNumber = 'alert_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/dependabot/alerts/{alert_number}'
            OperationId = 'dependabot/get-alert'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
