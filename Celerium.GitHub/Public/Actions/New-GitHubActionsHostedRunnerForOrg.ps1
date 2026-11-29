function New-GitHubActionsHostedRunnerForOrg {
<#
    .SYNOPSIS
        Create a GitHub-hosted runner for an organization

    .DESCRIPTION
        The New-GitHubActionsHostedRunnerForOrg cmdlet invokes the POST method of the /orgs/{org}/actions/hosted-runners endpoint (Create a GitHub-hosted runner for an organization)

        Creates a GitHub-hosted runner for an organization.
        OAuth tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

        Endpoint: POST /orgs/{org}/actions/hosted-runners
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        Name of the runner. Must be between 1 and 64 characters and may only contain upper and lowercase letters a-z, numbers 0-9, '.', '-', and '_'.

        Required unless -Body is used

    .PARAMETER Image
        The image of runner. To list all available images, use 'GET /actions/hosted-runners/images/github-owned' or 'GET /actions/hosted-runners/images/partner'.

        Required unless -Body is used

    .PARAMETER Size
        The machine size of the runner. To list available sizes, use 'GET actions/hosted-runners/machine-sizes'

        Required unless -Body is used

    .PARAMETER RunnerGroupId
        The existing runner group to add this runner to.

        Required unless -Body is used

        Body property [ runner_group_id ]

    .PARAMETER MaximumRunners
        The maximum amount of runners to scale up to. Runners will not auto-scale above this number. Use this setting to limit your cost.

        Body property [ maximum_runners ]

    .PARAMETER EnableStaticIp
        Whether this runner should be created with a static public IP. Note limit on account. To list limits on account, use 'GET actions/hosted-runners/limits'

        Body property [ enable_static_ip ]

    .PARAMETER ImageGen
        Whether this runner should be used to generate custom images.

        Body property [ image_gen ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubActionsHostedRunnerForOrg -Org 'github' -Name 'My Hosted runner' -Image @{ key = 'value' } -Size '4-core' -RunnerGroupId 1 -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/actions/hosted-runners

    .EXAMPLE
        New-GitHubActionsHostedRunnerForOrg -Org 'github' -Body @{ name = 'My Hosted runner' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/create-hosted-runner-for-org
        Category: actions / hosted-runners

    .LINK
        https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#create-a-github-hosted-runner-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsHostedRunnerForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewActionsHostedRunnerForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object]$Image,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Size,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long]$RunnerGroupId,

        [long]$MaximumRunners,

        [switch]$EnableStaticIp,

        [switch]$ImageGen,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; Image = 'image'; Size = 'size'; RunnerGroupId = 'runner_group_id'; MaximumRunners = 'maximum_runners'; EnableStaticIp = 'enable_static_ip'; ImageGen = 'image_gen' }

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
            Path        = '/orgs/{org}/actions/hosted-runners'
            OperationId = 'actions/create-hosted-runner-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a GitHub-hosted runner for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
