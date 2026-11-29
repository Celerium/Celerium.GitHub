function New-GitHubGist {
<#
    .SYNOPSIS
        Create a gist

    .DESCRIPTION
        The New-GitHubGist cmdlet invokes the POST method of the /gists endpoint (Create a gist)

        Allows you to add a new gist with one or more files.
        [!NOTE]
        Don't name your files "gistfile" with a numerical suffix. This is the format of the automatic naming scheme that Gist uses internally.

        Endpoint: POST /gists
        API version: 2026-03-10

    .PARAMETER Files
        Names and content for the files that make up the gist

        Required unless -Body is used

    .PARAMETER Description
        Description of the gist

    .PARAMETER Public
        Flag indicating whether the gist is public

        Default value: False

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubGist -Files @{ key = 'value' } -Body @{ key = 'value' }

        Invokes POST /gists

    .EXAMPLE
        New-GitHubGist -Body @{ files = @{ key = 'value' } }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gists/create
        Category: gists / gists
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#create-a-gist
        https://celerium.github.io/Celerium.GitHub/site/Gists/New-GitHubGist.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewGist')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object]$Files,

        [string]$Description,

        [object]$Public,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Files = 'files'; Description = 'description'; Public = 'public' }

        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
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
            Path        = '/gists'
            OperationId = 'gists/create'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a gist')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
