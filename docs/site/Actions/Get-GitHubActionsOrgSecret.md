---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsOrgSecret.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsOrgSecret
---
{% raw %}

# Get-GitHubActionsOrgSecret

## SYNOPSIS

Get an organization secret

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsOrgSecret [-Org] <string> [-SecretName] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsOrgSecret

## DESCRIPTION

The Get-GitHubActionsOrgSecret cmdlet invokes the GET method of the /orgs/{org}/actions/secrets/{secret_name} endpoint (Get an organization secret)

Gets a single organization secret without revealing its encrypted value.

The authenticated user must have collaborator access to a repository to create, update, or read secrets

OAuth tokens and personal access tokens (classic) need the'admin:org' scope to use this endpoint.
If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /orgs/{org}/actions/secrets/{secret_name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /orgs/{org}/actions/secrets/{secret_name}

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

### -SecretName

The name of the secret.

Path parameter [ secret_name ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

OperationId: actions/get-org-secret
Category: actions / secrets


## RELATED LINKS

- [](https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-organization-secret
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsOrgSecret.html)
- [https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-organization-secret
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsOrgSecret.html]()
{% endraw %}
