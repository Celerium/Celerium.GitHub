function Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams {
<#
    .SYNOPSIS
        Remove teams from the Copilot subscription for an organization

    .DESCRIPTION
        The Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams cmdlet invokes the DELETE method of the /orgs/{org}/copilot/billing/selected_teams endpoint (Remove teams from the Copilot subscription for an organization)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Sets seats for all members of each team specified to "pending cancellation".
        This will cause the members of the specified team(s) to lose access to GitHub Copilot at the end of the current billing cycle unless they retain access through another team.
        For more information about disabling access to Copilot, see "Revoking access to Copilot for members of your organization (https://docs.github.com/copilot/managing-copilot/managing-github-copilot-in-your-organization/managing-access-to-github-copilot-in-your-organization/revoking-access-to-copilot-for-members-of-your-organization)."

        Only organization owners can cancel Copilot seats for their organization members.

        The response contains the total number of seats set to "pending cancellation".

        OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'admin:org' scopes to use this endpoint.

        Endpoint: DELETE /orgs/{org}/copilot/billing/selected_teams
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SelectedTeams
        The names of teams from which to revoke access to GitHub Copilot.

        Required unless -Body is used

        Body property [ selected_teams ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams -Org 'github' -SelectedTeams 'value1', 'value2' -Body @{ key = 'value' }

        Invokes DELETE /orgs/{org}/copilot/billing/selected_teams

    .EXAMPLE
        Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams -Org 'github' -Body @{ selected_teams = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/cancel-copilot-seat-assignment-for-teams
        Category: copilot / copilot-user-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#remove-teams-from-the-copilot-subscription-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCopilotCancelCopilotSeatAssignmentForTeams')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$SelectedTeams,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ SelectedTeams = 'selected_teams' }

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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/copilot/billing/selected_teams'
            OperationId = 'copilot/cancel-copilot-seat-assignment-for-teams'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove teams from the Copilot subscription for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
