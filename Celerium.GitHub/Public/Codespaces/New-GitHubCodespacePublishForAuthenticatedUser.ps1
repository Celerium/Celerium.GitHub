function New-GitHubCodespacePublishForAuthenticatedUser {
<#
    .SYNOPSIS
        Create a repository from an unpublished codespace

    .DESCRIPTION
        The New-GitHubCodespacePublishForAuthenticatedUser cmdlet invokes the POST method of the /user/codespaces/{codespace_name}/publish endpoint (Create a repository from an unpublished codespace)

        Publishes an unpublished codespace, creating a new repository and assigning it to the codespace.

        The codespace's token is granted write permissions to the repository, allowing the user to push their changes.

        This will fail for a codespace that is already published, meaning it has an associated repository.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: POST /user/codespaces/{codespace_name}/publish
        API version: 2026-03-10

    .PARAMETER CodespaceName
        The name of the codespace.

        Path parameter [ codespace_name ]

    .PARAMETER Name
        A name for the new repository.

    .PARAMETER Private
        Whether the new repository should be private.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodespacePublishForAuthenticatedUser -CodespaceName '<codespace_name>'

        Invokes POST /user/codespaces/{codespace_name}/publish

    .EXAMPLE
        New-GitHubCodespacePublishForAuthenticatedUser -CodespaceName '<codespace_name>' -Body @{ name = '<name>' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/publish-for-authenticated-user
        Category: codespaces / codespaces

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-repository-from-an-unpublished-codespace
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespacePublishForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodespacePublishForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$CodespaceName,

        [string]$Name,

        [switch]$Private,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ CodespaceName = 'codespace_name' }
        $BodyMap = @{ Name = 'name'; Private = 'private' }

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
            Path        = '/user/codespaces/{codespace_name}/publish'
            OperationId = 'codespaces/publish-for-authenticated-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a repository from an unpublished codespace')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
