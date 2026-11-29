function New-GitHubRepositoryUsingTemplate {
<#
    .SYNOPSIS
        Create a repository using a template

    .DESCRIPTION
        The New-GitHubRepositoryUsingTemplate cmdlet invokes the POST method of the /repos/{template_owner}/{template_repo}/generate endpoint (Create a repository using a template)

        Creates a new repository using a repository template. Use the 'template_owner' and 'template_repo' route parameters to specify the repository to use as the template. If the repository is not public, the authenticated user must own or be a member of an organization that owns the repository. To check if a repository is available to use as a template, get the repository's information using the Get a repository (https://docs.github.com/rest/repos/repos#get-a-repository) endpoint and check that the 'is_template' key is 'true'.

        OAuth app tokens and personal access tokens (classic) need the 'public_repo' or 'repo' scope to create a public repository, and 'repo' scope to create a private repository.

        Endpoint: POST /repos/{template_owner}/{template_repo}/generate
        API version: 2026-03-10

    .PARAMETER TemplateOwner
        The account owner of the template repository. The name is not case sensitive.

        Path parameter [ template_owner ]

    .PARAMETER TemplateRepo
        The name of the template repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ template_repo ]

    .PARAMETER Name
        The name of the new repository.

        Required unless -Body is used

    .PARAMETER Owner
        The organization or person who will own the new repository. To create a new repository in an organization, the authenticated user must be a member of the specified organization.

    .PARAMETER Description
        A short description of the new repository.

    .PARAMETER IncludeAllBranches
        Set to 'true' to include the directory structure and files from all branches in the template repository, and not just the default branch. Default: 'false'.

        Body property [ include_all_branches ]

    .PARAMETER Private
        Either 'true' to create a new private repository or 'false' to create a new public one.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryUsingTemplate -TemplateOwner '<template_owner>' -TemplateRepo '<template_repo>' -Name 'Hello-World' -Body @{ key = 'value' }

        Invokes POST /repos/{template_owner}/{template_repo}/generate

    .EXAMPLE
        New-GitHubRepositoryUsingTemplate -TemplateOwner '<template_owner>' -TemplateRepo '<template_repo>' -Body @{ name = 'Hello-World' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-using-template
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template
        https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryUsingTemplate.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryUsingTemplate')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TemplateOwner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TemplateRepo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Owner,

        [string]$Description,

        [switch]$IncludeAllBranches,

        [switch]$Private,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ TemplateOwner = 'template_owner'; TemplateRepo = 'template_repo' }
        $BodyMap = @{ Name = 'name'; Owner = 'owner'; Description = 'description'; IncludeAllBranches = 'include_all_branches'; Private = 'private' }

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
            Path        = '/repos/{template_owner}/{template_repo}/generate'
            OperationId = 'repos/create-using-template'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a repository using a template')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
