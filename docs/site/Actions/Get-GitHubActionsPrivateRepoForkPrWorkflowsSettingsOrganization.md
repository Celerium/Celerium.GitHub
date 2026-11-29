---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization
---
{% raw %}

# Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization

## SYNOPSIS

Get private repo fork PR workflow settings for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsPrivateRepoForkPrWorkflowsSettingsOrganization

## DESCRIPTION

The Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos endpoint (Get private repo fork PR workflow settings for an organization)

Gets the settings for whether workflows from fork pull requests can run on private repositories in an organization.

Endpoint: GET /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization -Org 'github'
```

Invokes GET /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos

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

OperationId: actions/get-private-repo-fork-pr-workflows-settings-organization
Category: actions / permissions


## RELATED LINKS

- [](https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-private-repo-fork-pr-workflow-settings-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization.html)
- [https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-private-repo-fork-pr-workflow-settings-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsPrivateRepoForkPrWorkflowsSettingsOrganization.html]()
{% endraw %}
