function Set-GitHubGist {
<#
    .SYNOPSIS
        Update a gist

    .DESCRIPTION
        The Set-GitHubGist cmdlet invokes the PATCH method of the /gists/{gist_id} endpoint (Update a gist)

        Allows you to update a gist's description and to update, delete, or rename gist files. Files
        from the previous version of the gist that aren't explicitly changed during an edit
        are unchanged.

        At least one of 'description' or 'files' is required.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown. This is the default if you do not pass any specific media type.

        Endpoint: PATCH /gists/{gist_id}
        API version: 2026-03-10

    .PARAMETER GistId
        The unique identifier of the gist.

        Path parameter [ gist_id ]

    .PARAMETER Description
        The description of the gist.

    .PARAMETER Files
        The gist files to be updated, renamed, or deleted. Each 'key' must match the current filename
        (including extension) of the targeted gist file. For example: 'hello.py'.

        To delete a file, set the whole file to null. For example: 'hello.py : null'. The file will also be
        deleted if the specified object does not contain at least one of 'content' or 'filename'.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubGist -GistId '<gist_id>'

        Invokes PATCH /gists/{gist_id}

    .EXAMPLE
        Set-GitHubGist -GistId '<gist_id>' -Body @{ description = 'An updated gist description' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gists/update
        Category: gists / gists
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#update-a-gist
        https://celerium.github.io/Celerium.GitHub/site/Gists/Set-GitHubGist.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetGist')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GistId,

        [string]$Description,

        [object]$Files,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ GistId = 'gist_id' }
        $BodyMap = @{ Description = 'description'; Files = 'files' }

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
            Path        = '/gists/{gist_id}'
            OperationId = 'gists/update'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a gist')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
