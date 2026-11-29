function New-GitHubMarkdownRender {
<#
    .SYNOPSIS
        Render a Markdown document

    .DESCRIPTION
        The New-GitHubMarkdownRender cmdlet invokes the POST method of the /markdown endpoint (Render a Markdown document)

        Depending on what is rendered in the Markdown, you may need to provide additional token scopes for labels, such as 'issues:read' or 'pull_requests:read'.

        Endpoint: POST /markdown
        API version: 2026-03-10

    .PARAMETER Text
        The Markdown text to render in HTML.

        Required unless -Body is used

    .PARAMETER Mode
        The rendering mode.

        Default value: markdown

        Allowed values:
        'markdown', 'gfm'

    .PARAMETER Context
        The repository context to use when creating references in 'gfm' mode. For example, setting 'context' to 'octo-org/octo-repo' will change the text '#42' into an HTML link to issue 42 in the 'octo-org/octo-repo' repository.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubMarkdownRender -Text 'Hello **world**' -Body @{ key = 'value' }

        Invokes POST /markdown

    .EXAMPLE
        New-GitHubMarkdownRender -Body @{ text = 'Hello **world**' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: markdown/render
        Category: markdown / markdown

    .LINK
        https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document
        https://celerium.github.io/Celerium.GitHub/site/Markdown/New-GitHubMarkdownRender.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewMarkdownRender')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Text,

        [ValidateSet('markdown', 'gfm')]
        [string]$Mode,

        [string]$Context,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Text = 'text'; Mode = 'mode'; Context = 'context' }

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
            Path        = '/markdown'
            OperationId = 'markdown/render'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Render a Markdown document')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
