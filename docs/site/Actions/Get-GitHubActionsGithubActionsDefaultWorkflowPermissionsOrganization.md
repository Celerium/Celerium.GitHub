---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization
---
{% raw %}

# Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization

## SYNOPSIS

Get default workflow permissions for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization [-Org] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsGithubActionsDefaultWorkflowPermissionsOrganization

## DESCRIPTION

The Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/workflow endpoint (Get default workflow permissions for an organization)

Gets the default workflow permissions granted to the 'GITHUB_TOKEN' when running workflows in an organization,
as well as whether GitHub Actions can submit approving pull request reviews.
For more information, see
"Setting the permissions of the GITHUB_TOKEN for your organization (https://docs.github.com/organizations/managing-organization-settings/disabling-or-limiting-github-actions-for-your-organization#setting-the-permissions-of-the-github_token-for-your-organization)."

OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/actions/permissions/workflow
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization -Org 'github'
```

Invokes GET /orgs/{org}/actions/permissions/workflow

## PARAMETERS

### -Accept

The Accept header (media type) of the request
Default value: application/vnd.github+json

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### Objects with properties named like the path parameters can be piped to this function

{{ Fill in the Description }}

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: actions/get-github-actions-default-workflow-permissions-organization
Category: actions / permissions


## RELATED LINKS

- [](https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-default-workflow-permissions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization.html)
- [https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-default-workflow-permissions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsGithubActionsDefaultWorkflowPermissionsOrganization.html]()
{% endraw %}
