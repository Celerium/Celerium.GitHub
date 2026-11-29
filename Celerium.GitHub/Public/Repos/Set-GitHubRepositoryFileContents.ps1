function Set-GitHubRepositoryFileContents {
<#
    .SYNOPSIS
        Create or update file contents

    .DESCRIPTION
        The Set-GitHubRepositoryFileContents cmdlet invokes the PUT method of the /repos/{owner}/{repo}/contents/{path} endpoint (Create or update file contents)

        Creates a new file or replaces an existing file in a repository.
        [!NOTE]
        If you use this endpoint and the "Delete a file (https://docs.github.com/rest/repos/contents/#delete-a-file)" endpoint in parallel, the concurrent requests will conflict and you will receive errors. You must use these endpoints serially instead.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint. The 'workflow' scope is also required in order to modify files in the '.github/workflows' directory.

        Endpoint: PUT /repos/{owner}/{repo}/contents/{path}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Path
        path parameter

        Path parameter [ path ]

    .PARAMETER Message
        The commit message.

        Required unless -Body is used

    .PARAMETER Content
        The new file content, using Base64 encoding.

        Required unless -Body is used

    .PARAMETER Sha
        Required if you are updating a file. The blob SHA of the file being replaced.

    .PARAMETER Branch
        The branch name. Default: the repository's default branch.

    .PARAMETER Committer
        The person that committed the file. Default: the authenticated user.

    .PARAMETER Author
        The author of the file. Default: The 'committer' or the authenticated user if you omit 'committer'.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryFileContents -Owner 'octocat' -Repo 'Hello-World' -Path '<path>' -Message 'my commit message' -Content 'bXkgbmV3IGZpbGUgY29udGVudHM=' -Body @{ key = 'value' }

        Invokes PUT /repos/{owner}/{repo}/contents/{path}

    .EXAMPLE
        Set-GitHubRepositoryFileContents -Owner 'octocat' -Repo 'Hello-World' -Path '<path>' -Body @{ message = 'my commit message' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-or-update-file-contents
        Category: repos / contents

    .LINK
        https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#create-or-update-file-contents
        https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryFileContents.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryFileContents')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Path,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Message,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Content,

        [string]$Sha,

        [string]$Branch,

        [object]$Committer,

        [object]$Author,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Path = 'path' }
        $BodyMap = @{ Message = 'message'; Content = 'content'; Sha = 'sha'; Branch = 'branch'; Committer = 'committer'; Author = 'author' }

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
            Path        = '/repos/{owner}/{repo}/contents/{path}'
            OperationId = 'repos/create-or-update-file-contents'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Create or update file contents')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
