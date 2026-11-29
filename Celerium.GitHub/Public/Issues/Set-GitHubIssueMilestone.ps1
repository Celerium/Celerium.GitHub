function Set-GitHubIssueMilestone {
<#
    .SYNOPSIS
        Update a milestone

    .DESCRIPTION
        The Set-GitHubIssueMilestone cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/milestones/{milestone_number} endpoint (Update a milestone)

        Endpoint: PATCH /repos/{owner}/{repo}/milestones/{milestone_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER MilestoneNumber
        The number that identifies the milestone.

        Path parameter [ milestone_number ]

    .PARAMETER Title
        The title of the milestone.

    .PARAMETER State
        The state of the milestone. Either 'open' or 'closed'.

        Default value: open

        Allowed values:
        'open', 'closed'

    .PARAMETER Description
        A description of the milestone.

    .PARAMETER DueOn
        The milestone due date. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Body property [ due_on ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubIssueMilestone -Owner 'octocat' -Repo 'Hello-World' -MilestoneNumber 1

        Invokes PATCH /repos/{owner}/{repo}/milestones/{milestone_number}

    .EXAMPLE
        Set-GitHubIssueMilestone -Owner 'octocat' -Repo 'Hello-World' -MilestoneNumber 1 -Body @{ title = 'v1.0' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/update-milestone
        Category: issues / milestones

    .LINK
        https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#update-a-milestone
        https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueMilestone.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetIssueMilestone')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$MilestoneNumber,

        [string]$Title,

        [ValidateSet('open', 'closed')]
        [string]$State,

        [string]$Description,

        [string]$DueOn,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; MilestoneNumber = 'milestone_number' }
        $BodyMap = @{ Title = 'title'; State = 'state'; Description = 'description'; DueOn = 'due_on' }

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
            Path        = '/repos/{owner}/{repo}/milestones/{milestone_number}'
            OperationId = 'issues/update-milestone'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a milestone')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
