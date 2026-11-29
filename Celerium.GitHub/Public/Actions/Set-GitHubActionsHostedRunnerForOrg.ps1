function Set-GitHubActionsHostedRunnerForOrg {
<#
    .SYNOPSIS
        Update a GitHub-hosted runner for an organization

    .DESCRIPTION
        The Set-GitHubActionsHostedRunnerForOrg cmdlet invokes the PATCH method of the /orgs/{org}/actions/hosted-runners/{hosted_runner_id} endpoint (Update a GitHub-hosted runner for an organization)

        Updates a GitHub-hosted runner for an organization.
        OAuth app tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

        Endpoint: PATCH /orgs/{org}/actions/hosted-runners/{hosted_runner_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER HostedRunnerId
        Unique identifier of the GitHub-hosted runner.

        Path parameter [ hosted_runner_id ]

    .PARAMETER Name
        Name of the runner. Must be between 1 and 64 characters and may only contain upper and lowercase letters a-z, numbers 0-9, '.', '-', and '_'.

    .PARAMETER RunnerGroupId
        The existing runner group to add this runner to.

        Body property [ runner_group_id ]

    .PARAMETER MaximumRunners
        The maximum amount of runners to scale up to. Runners will not auto-scale above this number. Use this setting to limit your cost.

        Body property [ maximum_runners ]

    .PARAMETER EnableStaticIp
        Whether this runner should be updated with a static public IP. Note limit on account. To list limits on account, use 'GET actions/hosted-runners/limits'

        Body property [ enable_static_ip ]

    .PARAMETER Size
        The machine size of the runner. To list available sizes, use 'GET actions/hosted-runners/machine-sizes'

    .PARAMETER ImageSource
        The source type of the runner image to use. Must match the source of the image specified by 'image_id'. Can be one of 'github', 'partner', or 'custom'.

        Body property [ image_source ]

        Allowed values:
        'github', 'partner', 'custom'

    .PARAMETER ImageId
        The unique identifier of the runner image. To list available images, use 'GET /actions/hosted-runners/images/github-owned', 'GET /actions/hosted-runners/images/partner', or 'GET /actions/hosted-runners/images/custom'.

        Body property [ image_id ]

    .PARAMETER ImageVersion
        The version of the runner image to deploy. This is relevant only for runners using custom images.

        Body property [ image_version ]

    .PARAMETER ImageGen
        Whether to enable image generation for this runner pool. When enabled, the runner pool is used to build and publish custom runner images.

        Body property [ image_gen ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsHostedRunnerForOrg -Org 'github' -HostedRunnerId 1

        Invokes PATCH /orgs/{org}/actions/hosted-runners/{hosted_runner_id}

    .EXAMPLE
        Set-GitHubActionsHostedRunnerForOrg -Org 'github' -HostedRunnerId 1 -Body @{ name = 'My larger runner' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/update-hosted-runner-for-org
        Category: actions / hosted-runners

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#update-a-github-hosted-runner-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsHostedRunnerForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsHostedRunnerForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$HostedRunnerId,

        [string]$Name,

        [long]$RunnerGroupId,

        [long]$MaximumRunners,

        [switch]$EnableStaticIp,

        [string]$Size,

        [ValidateSet('github', 'partner', 'custom')]
        [string]$ImageSource,

        [string]$ImageId,

        [string]$ImageVersion,

        [switch]$ImageGen,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; HostedRunnerId = 'hosted_runner_id' }
        $BodyMap = @{ Name = 'name'; RunnerGroupId = 'runner_group_id'; MaximumRunners = 'maximum_runners'; EnableStaticIp = 'enable_static_ip'; Size = 'size'; ImageSource = 'image_source'; ImageId = 'image_id'; ImageVersion = 'image_version'; ImageGen = 'image_gen' }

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
            Path        = '/orgs/{org}/actions/hosted-runners/{hosted_runner_id}'
            OperationId = 'actions/update-hosted-runner-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a GitHub-hosted runner for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
