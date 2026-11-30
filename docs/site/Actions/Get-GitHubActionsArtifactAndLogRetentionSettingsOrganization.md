---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization
---
{% raw %}

# Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization

## SYNOPSIS

Get artifact and log retention settings for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsArtifactAndLogRetentionSettingsOrganization

## DESCRIPTION

The Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/artifact-and-log-retention endpoint (Get artifact and log retention settings for an organization)

Gets retention settings for checks, workflow runs, commit statuses, artifacts, and logs for an organization.

Checks include check suites, check runs, and check annotations.
These settings also apply to checks and commit statuses created by third-party integrations, and are not limited to data created by GitHub Actions.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope or the "Actions policies" fine-grained permission to use this endpoint.

Endpoint: GET /orgs/{org}/actions/permissions/artifact-and-log-retention
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization -Org 'github'
```

Invokes GET /orgs/{org}/actions/permissions/artifact-and-log-retention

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

OperationId: actions/get-artifact-and-log-retention-settings-organization
Category: actions / permissions


## RELATED LINKS

- [](https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-artifact-and-log-retention-settings-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization.html)
- [https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-artifact-and-log-retention-settings-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsArtifactAndLogRetentionSettingsOrganization.html]()
{% endraw %}
