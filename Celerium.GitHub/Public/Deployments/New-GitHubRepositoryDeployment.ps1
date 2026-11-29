function New-GitHubRepositoryDeployment {
<#
    .SYNOPSIS
        Create a deployment

    .DESCRIPTION
        The New-GitHubRepositoryDeployment cmdlet invokes the POST method of the /repos/{owner}/{repo}/deployments endpoint (Create a deployment)

        Deployments offer a few configurable parameters with certain defaults.

        The 'ref' parameter can be any named branch, tag, or SHA. At GitHub we often deploy branches and verify them
        before we merge a pull request.

        The 'environment' parameter allows deployments to be issued to different runtime environments. Teams often have
        multiple environments for verifying their applications, such as 'production', 'staging', and 'qa'. This parameter
        makes it easier to track which environments have requested deployments. The default environment is 'production'.

        The 'auto_merge' parameter is used to ensure that the requested ref is not behind the repository's default branch. If
        the ref _is_ behind the default branch for the repository, we will attempt to merge it for you. If the merge succeeds,
        the API will return a successful merge commit. If merge conflicts prevent the merge from succeeding, the API will
        return a failure response.

        By default, commit statuses (https://docs.github.com/rest/commits/statuses) for every submitted context must be in a 'success'
        state. The 'required_contexts' parameter allows you to specify a subset of contexts that must be 'success', or to
        specify contexts that have not yet been submitted. You are not required to use commit statuses to deploy. If you do
        not require any contexts or create any commit statuses, the deployment will always succeed.

        The 'payload' parameter is available for any extra information that a deployment system might need. It is a JSON text
        field that will be passed on when a deployment event is dispatched.

        The 'task' parameter is used by the deployment system to allow different execution paths. In the web world this might
        be 'deploy:migrations' to run schema changes on the system. In the compiled world this could be a flag to compile an
        application with debugging enabled.

        Merged branch response:

        You will see this response when GitHub automatically merges the base branch into the topic branch instead of creating
        a deployment. This auto-merge happens when:
        - Auto-merge option is enabled in the repository
        - Topic branch does not include the latest changes on the base branch, which is 'master' in the response example
        - There are no merge conflicts

        If there are no new commits in the base branch, a new request to create a deployment should give a successful
        response.

        Merge conflict response:

        This error happens when the 'auto_merge' option is enabled and when the default branch (in this case 'master'), can't
        be merged into the branch that's being deployed (in this case 'topic-branch'), due to merge conflicts.

        Failed commit status checks:

        This error happens when the 'required_contexts' parameter indicates that one or more contexts need to have a 'success'
        status for the commit to be deployed, but one or more of the required contexts do not have a state of 'success'.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repo_deployment' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/deployments
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Ref
        The ref to deploy. This can be a branch, tag, or SHA.

        Required unless -Body is used

    .PARAMETER Task
        Specifies a task to execute (e.g., 'deploy' or 'deploy:migrations').

        Default value: deploy

    .PARAMETER AutoMerge
        Attempts to automatically merge the default branch into the requested ref, if it's behind the default branch.

        Body property [ auto_merge ]

    .PARAMETER RequiredContexts
        The status (https://docs.github.com/rest/commits/statuses) contexts to verify against commit status checks. If you omit this parameter, GitHub verifies all unique contexts before creating a deployment. To bypass checking entirely, pass an empty array. Defaults to all unique contexts.

        Body property [ required_contexts ]

    .PARAMETER Payload
        JSON payload with extra information about the deployment.

    .PARAMETER Environment
        Name for the target deployment environment (e.g., 'production', 'staging', 'qa').

        Default value: production

    .PARAMETER Description
        Short description of the deployment.

    .PARAMETER TransientEnvironment
        Specifies if the given environment is specific to the deployment and will no longer exist at some point in the future. Default: 'false'

        Body property [ transient_environment ]

    .PARAMETER ProductionEnvironment
        Specifies if the given environment is one that end-users directly interact with. Default: 'true' when 'environment' is 'production' and 'false' otherwise.

        Body property [ production_environment ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryDeployment -Owner 'octocat' -Repo 'Hello-World' -Ref 'topic-branch' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/deployments

    .EXAMPLE
        New-GitHubRepositoryDeployment -Owner 'octocat' -Repo 'Hello-World' -Body @{ ref = 'topic-branch' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-deployment
        Category: deployments / deployments

    .LINK
        https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#create-a-deployment
        https://celerium.github.io/Celerium.GitHub/site/Deployments/New-GitHubRepositoryDeployment.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryDeployment')]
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
        [string]$Ref,

        [string]$Task,

        [switch]$AutoMerge,

        [string[]]$RequiredContexts,

        [object]$Payload,

        [string]$Environment,

        [string]$Description,

        [switch]$TransientEnvironment,

        [switch]$ProductionEnvironment,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Ref = 'ref'; Task = 'task'; AutoMerge = 'auto_merge'; RequiredContexts = 'required_contexts'; Payload = 'payload'; Environment = 'environment'; Description = 'description'; TransientEnvironment = 'transient_environment'; ProductionEnvironment = 'production_environment' }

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
            Path        = '/repos/{owner}/{repo}/deployments'
            OperationId = 'repos/create-deployment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a deployment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
