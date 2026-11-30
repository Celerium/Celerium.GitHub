---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceMachinesForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodespaceMachinesForAuthenticatedUser
---
{% raw %}

# Get-GitHubCodespaceMachinesForAuthenticatedUser

## SYNOPSIS

List machine types for a codespace

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodespaceMachinesForAuthenticatedUser [-CodespaceName] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodespaceMachinesForAuthenticatedUser

## DESCRIPTION

The Get-GitHubCodespaceMachinesForAuthenticatedUser cmdlet invokes the GET method of the /user/codespaces/{codespace_name}/machines endpoint (List machine types for a codespace)

List the machine types a codespace can transition to use.

OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

Endpoint: GET /user/codespaces/{codespace_name}/machines
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /user/codespaces/{codespace_name}/machines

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

### -CodespaceName

The name of the codespace.

Path parameter [ codespace_name ]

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

OperationId: codespaces/codespace-machines-for-authenticated-user
Category: codespaces / machines
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/machines?apiVersion=2026-03-10#list-machine-types-for-a-codespace
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceMachinesForAuthenticatedUser.html)
- [https://docs.github.com/rest/codespaces/machines?apiVersion=2026-03-10#list-machine-types-for-a-codespace
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceMachinesForAuthenticatedUser.html]()
{% endraw %}
