function New-GitHubIssueArtifact {
<#
    .SYNOPSIS
        Create an issue artifact

    .DESCRIPTION
        The New-GitHubIssueArtifact cmdlet invokes the POST method of the /repos/{owner}/{repo}/issues/{issue_number}/artifacts endpoint (Create an issue artifact)

        Creates an artifact attached to an issue.

        The artifact type defaults to 'generic' when omitted. Creating an artifact
        requires permission to update the issue.

        The request can return '403' if the repository is read-only or locked, or a
        GitHub App installation has only 'issues: read' permission.

        To create an HTML artifact, set 'type' to 'embedded_html' and provide the HTML source
        in 'body'. Open the returned 'html_url' to inspect the source, then select
        Preview to view the rendered artifact. Select Show source to return
        to the HTML source.

        Endpoint: POST /repos/{owner}/{repo}/issues/{issue_number}/artifacts
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER IssueNumber
        The number that identifies the issue.

        Path parameter [ issue_number ]

    .PARAMETER Name
        The human-readable name of the artifact.

        Required unless -Body is used

    .PARAMETER BodyText
        The artifact content. For 'embedded_html' artifacts, provide the HTML source.

        Required unless -Body is used

        Body property [ body ]

    .PARAMETER Type
        The artifact type.

        Default value: generic

        Allowed values:
        'generic', 'link', 'plan', 'embedded_html'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubIssueArtifact -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Name 'Research notes' -BodyText '<body>' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/issues/{issue_number}/artifacts

    .EXAMPLE
        New-GitHubIssueArtifact -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ name = 'Research notes' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/create-issue-artifact
        Category: issues / artifacts

    .LINK
        https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#create-an-issue-artifact
        https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueArtifact.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewIssueArtifact')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$BodyText,

        [ValidateSet('generic', 'link', 'plan', 'embedded_html')]
        [string]$Type,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number' }
        $BodyMap = @{ Name = 'name'; BodyText = 'body'; Type = 'type' }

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
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/artifacts'
            OperationId = 'issues/create-issue-artifact'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an issue artifact')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
