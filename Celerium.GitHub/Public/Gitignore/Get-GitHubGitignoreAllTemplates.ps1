function Get-GitHubGitignoreAllTemplates {
<#
    .SYNOPSIS
        Get all gitignore templates

    .DESCRIPTION
        The Get-GitHubGitignoreAllTemplates cmdlet invokes the GET method of the /gitignore/templates endpoint (Get all gitignore templates)

        List all templates available to pass as an option when creating a repository (https://docs.github.com/rest/repos/repos#create-a-repository-for-the-authenticated-user).

        Endpoint: GET /gitignore/templates
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGitignoreAllTemplates

        Invokes GET /gitignore/templates

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gitignore/get-all-templates
        Category: gitignore / gitignore

    .LINK
        https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-all-gitignore-templates
        https://celerium.github.io/Celerium.GitHub/site/Gitignore/Get-GitHubGitignoreAllTemplates.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGitignoreAllTemplates')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/gitignore/templates'
            OperationId = 'gitignore/get-all-templates'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
