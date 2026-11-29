function Set-GitHubIssueLabel {
<#
    .SYNOPSIS
        Update a label

    .DESCRIPTION
        The Set-GitHubIssueLabel cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/labels/{name} endpoint (Update a label)

        Updates a label using the given label name.

        Endpoint: PATCH /repos/{owner}/{repo}/labels/{name}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Name
        The name value of the request

        Path parameter [ name ]

    .PARAMETER NewName
        The new name of the label. Emoji can be added to label names, using either native emoji or colon-style markup. For example, typing ':strawberry:' will render the emoji :strawberry: (https://github.githubassets.com/images/icons/emoji/unicode/1f353.png). For a full list of available emoji and codes, see "Emoji cheat sheet (https://github.com/ikatyang/emoji-cheat-sheet)."

        Body property [ new_name ]

    .PARAMETER Color
        The hexadecimal color code (http://www.color-hex.com/) for the label, without the leading '#'.

    .PARAMETER Description
        A short description of the label. Must be 100 characters or fewer.

    .PARAMETER Archived
        Whether to archive or unarchive the label. Archived labels cannot be added to issues or pull requests. For more information, see "Archiving labels (https://docs.github.com/issues/organizing-your-work-with-labels/managing-labels)."

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubIssueLabel -Owner 'octocat' -Repo 'Hello-World' -Name '<name>'

        Invokes PATCH /repos/{owner}/{repo}/labels/{name}

    .EXAMPLE
        Set-GitHubIssueLabel -Owner 'octocat' -Repo 'Hello-World' -Name '<name>' -Body @{ new_name = 'bug :bug:' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/update-label
        Category: issues / labels

    .LINK
        https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#update-a-label
        https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueLabel.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetIssueLabel')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$NewName,

        [string]$Color,

        [string]$Description,

        [switch]$Archived,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Name = 'name' }
        $BodyMap = @{ NewName = 'new_name'; Color = 'color'; Description = 'description'; Archived = 'archived' }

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
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/labels/{name}'
            OperationId = 'issues/update-label'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a label')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
