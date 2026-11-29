function New-GitHubRepositoryPagesDeployment {
<#
    .SYNOPSIS
        Create a GitHub Pages deployment

    .DESCRIPTION
        The New-GitHubRepositoryPagesDeployment cmdlet invokes the POST method of the /repos/{owner}/{repo}/pages/deployments endpoint (Create a GitHub Pages deployment)

        Create a GitHub Pages deployment for a repository.

        The authenticated user must have write permission to the repository.

        Endpoint: POST /repos/{owner}/{repo}/pages/deployments
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PagesBuildVersion
        A unique string that represents the version of the build for this deployment.

        Required unless -Body is used

        Body property [ pages_build_version ]

        Default value: GITHUB_SHA

    .PARAMETER OidcToken
        The OIDC token issued by GitHub Actions certifying the origin of the deployment.

        Required unless -Body is used

        Body property [ oidc_token ]

    .PARAMETER ArtifactId
        The ID of an artifact that contains the .zip or .tar of static assets to deploy. The artifact belongs to the repository. Either 'artifact_id' or 'artifact_url' are required.

        Body property [ artifact_id ]

    .PARAMETER ArtifactUrl
        The URL of an artifact that contains the .zip or .tar of static assets to deploy. The artifact belongs to the repository. Either 'artifact_id' or 'artifact_url' are required.

        Body property [ artifact_url ]

    .PARAMETER Environment
        The target environment for this GitHub Pages deployment.

        Default value: github-pages

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryPagesDeployment -Owner 'octocat' -Repo 'Hello-World' -PagesBuildVersion '4fd754f7e594640989b406850d0bc8f06a121251' -OidcToken '<oidc_token>' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/pages/deployments

    .EXAMPLE
        New-GitHubRepositoryPagesDeployment -Owner 'octocat' -Repo 'Hello-World' -Body @{ pages_build_version = '4fd754f7e594640989b406850d0bc8f06a121251' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-pages-deployment
        Category: pages / pages

    .LINK
        https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-github-pages-deployment
        https://celerium.github.io/Celerium.GitHub/site/Pages/New-GitHubRepositoryPagesDeployment.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryPagesDeployment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$PagesBuildVersion,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$OidcToken,

        [double]$ArtifactId,

        [string]$ArtifactUrl,

        [string]$Environment,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ PagesBuildVersion = 'pages_build_version'; OidcToken = 'oidc_token'; ArtifactId = 'artifact_id'; ArtifactUrl = 'artifact_url'; Environment = 'environment' }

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
            Path        = '/repos/{owner}/{repo}/pages/deployments'
            OperationId = 'repos/create-pages-deployment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a GitHub Pages deployment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
