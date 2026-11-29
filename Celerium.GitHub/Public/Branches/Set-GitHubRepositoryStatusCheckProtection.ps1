function Set-GitHubRepositoryStatusCheckProtection {
<#
    .SYNOPSIS
        Update status check protection

    .DESCRIPTION
        The Set-GitHubRepositoryStatusCheckProtection cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks endpoint (Update status check protection)

        Protected branches are available in public repositories with GitHub Free and GitHub Free for organizations, and in public and private repositories with GitHub Pro, GitHub Team, GitHub Enterprise Cloud, and GitHub Enterprise Server. For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

        Updating required status checks requires admin or owner permissions to the repository and branch protection to be enabled.

        Endpoint: PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Branch
        The name of the branch. Cannot contain wildcard characters. To use wildcard characters in branch names, use the GraphQL API (https://docs.github.com/graphql).

        Path parameter [ branch ]

    .PARAMETER Strict
        Require branches to be up to date before merging.

    .PARAMETER Contexts
        Closing down notice: The list of status checks to require in order to merge into this branch. If any of these checks have recently been set by a particular GitHub App, they will be required to come from that app in future for the branch to merge. Use 'checks' instead of 'contexts' for more fine-grained control.

        This property is deprecated

    .PARAMETER Checks
        The list of status checks to require in order to merge into this branch.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryStatusCheckProtection -Owner 'octocat' -Repo 'Hello-World' -Branch '<branch>'

        Invokes PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks

    .EXAMPLE
        Set-GitHubRepositoryStatusCheckProtection -Owner 'octocat' -Repo 'Hello-World' -Branch '<branch>' -Body @{ strict = $true }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update-status-check-protection
        Category: branches / branch-protection

    .LINK
        https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-status-check-protection
        https://celerium.github.io/Celerium.GitHub/site/Branches/Set-GitHubRepositoryStatusCheckProtection.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryStatusCheckProtection')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Branch,

        [switch]$Strict,

        [string[]]$Contexts,

        [object[]]$Checks,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Branch = 'branch' }
        $BodyMap = @{ Strict = 'strict'; Contexts = 'contexts'; Checks = 'checks' }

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
            Path        = '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks'
            OperationId = 'repos/update-status-check-protection'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update status check protection')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
