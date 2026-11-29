function Get-GitHubGitignoreTemplate {
<#
    .SYNOPSIS
        Get a gitignore template

    .DESCRIPTION
        The Get-GitHubGitignoreTemplate cmdlet invokes the GET method of the /gitignore/templates/{name} endpoint (Get a gitignore template)

        Get the content of a gitignore template.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw .gitignore contents.

        Endpoint: GET /gitignore/templates/{name}
        API version: 2026-03-10

    .PARAMETER Name
        The name value of the request

        Path parameter [ name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGitignoreTemplate -Name '<name>'

        Invokes GET /gitignore/templates/{name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gitignore/get-template
        Category: gitignore / gitignore

    .LINK
        https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-a-gitignore-template
        https://celerium.github.io/Celerium.GitHub/site/Gitignore/Get-GitHubGitignoreTemplate.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGitignoreTemplate')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Accept
    )

    process {

        $PathMap = @{ Name = 'name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/gitignore/templates/{name}'
            OperationId = 'gitignore/get-template'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
