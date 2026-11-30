---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsAllowedActionsOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsAllowedActionsOrganization
---
{% raw %}

# Get-GitHubActionsAllowedActionsOrganization

## SYNOPSIS

Get allowed actions and reusable workflows for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsAllowedActionsOrganization [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsAllowedActionsOrganization

## DESCRIPTION

The Get-GitHubActionsAllowedActionsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/selected-actions endpoint (Get allowed actions and reusable workflows for an organization)

Gets the selected actions and reusable workflows that are allowed in an organization.
To use this endpoint, the organization permission policy for 'allowed_actions' must be configured to 'selected'.
For more information, see "Set GitHub Actions permissions for an organization (#set-github-actions-permissions-for-an-organization)."

OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/actions/permissions/selected-actions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsAllowedActionsOrganization -Org 'github'
```

Invokes GET /orgs/{org}/actions/permissions/selected-actions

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

OperationId: actions/get-allowed-actions-organization
Category: actions / permissions


## RELATED LINKS

- [](https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsAllowedActionsOrganization.html)
- [https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsAllowedActionsOrganization.html]()
{% endraw %}
