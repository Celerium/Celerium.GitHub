function New-GitHubRepositoryTransfer {
<#
    .SYNOPSIS
        Transfer a repository

    .DESCRIPTION
        The New-GitHubRepositoryTransfer cmdlet invokes the POST method of the /repos/{owner}/{repo}/transfer endpoint (Transfer a repository)

        A transfer request will need to be accepted by the new owner when transferring a personal repository to another user. The response will contain the original 'owner', and the transfer will continue asynchronously. For more details on the requirements to transfer personal and organization-owned repositories, see about repository transfers (https://docs.github.com/articles/about-repository-transfers/).

        Endpoint: POST /repos/{owner}/{repo}/transfer
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER NewOwner
        The username or organization name the repository will be transferred to.

        Required unless -Body is used

        Body property [ new_owner ]

    .PARAMETER NewName
        The new name to be given to the repository.

        Body property [ new_name ]

    .PARAMETER TeamIds
        ID of the team or teams to add to the repository. Teams can only be added to organization-owned repositories.

        Body property [ team_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryTransfer -Owner 'octocat' -Repo 'Hello-World' -NewOwner 'github' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/transfer

    .EXAMPLE
        New-GitHubRepositoryTransfer -Owner 'octocat' -Repo 'Hello-World' -Body @{ new_owner = 'github' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/transfer
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#transfer-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryTransfer.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryTransfer')]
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
        [string]$NewOwner,

        [string]$NewName,

        [long[]]$TeamIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ NewOwner = 'new_owner'; NewName = 'new_name'; TeamIds = 'team_ids' }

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
            Path        = '/repos/{owner}/{repo}/transfer'
            OperationId = 'repos/transfer'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Transfer a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
