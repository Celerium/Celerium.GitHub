function Set-GitHubIssueArtifact {
<#
    .SYNOPSIS
        Update an issue artifact

    .DESCRIPTION
        The Set-GitHubIssueArtifact cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number} endpoint (Update an issue artifact)

        Updates the name, body, or both for an artifact attached to an issue.

        Updating an artifact requires permission to update the issue.

        The request can return '403' if the repository is read-only or locked, or a
        GitHub App installation has only 'issues: read' permission.

        Endpoint: PATCH /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}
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

    .PARAMETER ArtifactNumber
        The artifact number within the issue.

        Path parameter [ artifact_number ]

    .PARAMETER Name
        The new human-readable name of the artifact.

    .PARAMETER BodyText
        The new artifact content.

        Body property [ body ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubIssueArtifact -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -ArtifactNumber 1

        Invokes PATCH /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}

    .EXAMPLE
        Set-GitHubIssueArtifact -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -ArtifactNumber 1 -Body @{ name = 'Revised implementation plan' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/update-issue-artifact
        Category: issues / artifacts

    .LINK
        https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#update-an-issue-artifact
        https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueArtifact.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetIssueArtifact')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$ArtifactNumber,

        [string]$Name,

        [string]$BodyText,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number'; ArtifactNumber = 'artifact_number' }
        $BodyMap = @{ Name = 'name'; BodyText = 'body' }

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
            elseif ($null -ne $RequestBody) { throw 'The -Body value must be a hashtable or object when it is combined with other body parameters' }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}'
            OperationId = 'issues/update-issue-artifact'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update an issue artifact')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
