function Get-GitHubSecretScanningAlert {
<#
    .SYNOPSIS
        Get a secret scanning alert

    .DESCRIPTION
        The Get-GitHubSecretScanningAlert cmdlet invokes the GET method of the /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number} endpoint (Get a secret scanning alert)

        Gets a single secret scanning alert detected in an eligible repository.

        The authenticated user must be an administrator for the repository or for the organization that owns the repository to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'security_events' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Endpoint: GET /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER AlertNumber
        The number that identifies an alert. You can find this at the end of the URL for a code scanning alert within GitHub, and in the 'number' field in the response from the 'GET /repos/{owner}/{repo}/code-scanning/alerts' operation.

        Path parameter [ alert_number ]

    .PARAMETER HideSecret
        A boolean value representing whether or not to hide literal secrets in the results.

        Query parameter [ hide_secret ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecretScanningAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1

        Invokes GET /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/get-alert
        Category: secret-scanning / secret-scanning

    .LINK
        https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-a-secret-scanning-alert
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningAlert.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'HideSecret')]
    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecretScanningAlert')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AlertNumber,

        [switch]$HideSecret,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AlertNumber = 'alert_number' }
        $QueryMap = @{ HideSecret = 'hide_secret' }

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
            Path        = '/repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}'
            OperationId = 'secret-scanning/get-alert'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
