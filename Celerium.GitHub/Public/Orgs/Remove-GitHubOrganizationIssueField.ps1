function Remove-GitHubOrganizationIssueField {
<#
    .SYNOPSIS
        Delete issue field for an organization

    .DESCRIPTION
        The Remove-GitHubOrganizationIssueField cmdlet invokes the DELETE method of the /orgs/{org}/issue-fields/{issue_field_id} endpoint (Delete issue field for an organization)

        Deletes an issue field for an organization.

        You can find out more about issue fields in Managing issue fields in an organization (https://docs.github.com/issues/tracking-your-work-with-issues/using-issues/managing-issue-fields-in-an-organization).

        To use this endpoint, the authenticated user must be an administrator for the organization. OAuth app tokens and
        personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/issue-fields/{issue_field_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER IssueFieldId
        The unique identifier of the issue field.

        Path parameter [ issue_field_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubOrganizationIssueField -Org 'github' -IssueFieldId 1

        Invokes DELETE /orgs/{org}/issue-fields/{issue_field_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/delete-issue-field
        Category: orgs / issue-fields

    .LINK
        https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#delete-issue-field-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationIssueField.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveOrganizationIssueField')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$IssueFieldId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; IssueFieldId = 'issue_field_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/issue-fields/{issue_field_id}'
            OperationId = 'orgs/delete-issue-field'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete issue field for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
