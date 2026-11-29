function New-GitHubCodeScanningVariantAnalysis {
<#
    .SYNOPSIS
        Create a CodeQL variant analysis

    .DESCRIPTION
        The New-GitHubCodeScanningVariantAnalysis cmdlet invokes the POST method of the /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses endpoint (Create a CodeQL variant analysis)

        Creates a new CodeQL variant analysis, which will run a CodeQL query against one or more repositories.

        Get started by learning more about running CodeQL queries at scale with Multi-Repository Variant Analysis (https://docs.github.com/code-security/codeql-for-vs-code/getting-started-with-codeql-for-vs-code/running-codeql-queries-at-scale-with-multi-repository-variant-analysis).

        Use the 'owner' and 'repo' parameters in the URL to specify the controller repository that
        will be used for running GitHub Actions workflows and storing the results of the CodeQL variant analysis.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Language
        The language targeted by the CodeQL query

        Allowed values:
        'actions', 'cpp', 'csharp', 'go', 'java', 'javascript', 'python', 'ruby', 'rust', 'swift'

    .PARAMETER QueryPack
        A Base64-encoded tarball containing a CodeQL query and all its dependencies

        Body property [ query_pack ]

    .PARAMETER Repositories
        List of repository names (in the form 'owner/repo-name') to run the query against. Precisely one property from 'repositories', 'repository_lists' and 'repository_owners' is required.

    .PARAMETER RepositoryLists
        List of repository lists to run the query against. Precisely one property from 'repositories', 'repository_lists' and 'repository_owners' is required.

        Body property [ repository_lists ]

    .PARAMETER RepositoryOwners
        List of organization or user names whose repositories the query should be run against. Precisely one property from 'repositories', 'repository_lists' and 'repository_owners' is required.

        Body property [ repository_owners ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodeScanningVariantAnalysis -Owner 'octocat' -Repo 'Hello-World'

        Invokes POST /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses

    .EXAMPLE
        New-GitHubCodeScanningVariantAnalysis -Owner 'octocat' -Repo 'Hello-World' -Body @{ language = 'actions' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/create-variant-analysis
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#create-a-codeql-variant-analysis
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/New-GitHubCodeScanningVariantAnalysis.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodeScanningVariantAnalysis')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [ValidateSet('actions', 'cpp', 'csharp', 'go', 'java', 'javascript', 'python', 'ruby', 'rust', 'swift')]
        [string]$Language,

        [string]$QueryPack,

        [string[]]$Repositories,

        [string[]]$RepositoryLists,

        [string[]]$RepositoryOwners,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Language = 'language'; QueryPack = 'query_pack'; Repositories = 'repositories'; RepositoryLists = 'repository_lists'; RepositoryOwners = 'repository_owners' }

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
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/code-scanning/codeql/variant-analyses'
            OperationId = 'code-scanning/create-variant-analysis'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a CodeQL variant analysis')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
