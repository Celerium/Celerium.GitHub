function Remove-GitHubRepositoryFile {
<#
    .SYNOPSIS
        Delete a file

    .DESCRIPTION
        The Remove-GitHubRepositoryFile cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/contents/{path} endpoint (Delete a file)

        Deletes a file in a repository.

        You can provide an additional 'committer' parameter, which is an object containing information about the committer. Or, you can provide an 'author' parameter, which is an object containing information about the author.

        The 'author' section is optional and is filled in with the 'committer' information if omitted. If the 'committer' information is omitted, the authenticated user's information is used.

        You must provide values for both 'name' and 'email', whether you choose to use 'author' or 'committer'. Otherwise, you'll receive a '422' status code.
        [!NOTE]
        If you use this endpoint and the "Create or update file contents (https://docs.github.com/rest/repos/contents/#create-or-update-file-contents)" endpoint in parallel, the concurrent requests will conflict and you will receive errors. You must use these endpoints serially instead.

        Endpoint: DELETE /repos/{owner}/{repo}/contents/{path}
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

    .PARAMETER Sha
        The blob SHA of the file being deleted.

        Required unless -Body is used

    .PARAMETER Branch
        The branch name. Default: the repository's default branch

    .PARAMETER Committer
        object containing information about the committer.

    .PARAMETER Author
        object containing information about the author.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubRepositoryFile -Owner 'octocat' -Repo 'Hello-World' -Path '<path>' -Message 'my commit message' -Sha '329688480d39049927147c162b9d2deaf885005f' -Body @{ key = 'value' }

        Invokes DELETE /repos/{owner}/{repo}/contents/{path}

    .EXAMPLE
        Remove-GitHubRepositoryFile -Owner 'octocat' -Repo 'Hello-World' -Path '<path>' -Body @{ message = 'my commit message' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/delete-file
        Category: repos / contents

    .LINK
        https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#delete-a-file
        https://celerium.github.io/Celerium.GitHub/site/Repos/Remove-GitHubRepositoryFile.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveRepositoryFile')]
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
        $BodyMap = @{ Message = 'message'; Sha = 'sha'; Branch = 'branch'; Committer = 'committer'; Author = 'author' }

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
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/contents/{path}'
            OperationId = 'repos/delete-file'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a file')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
