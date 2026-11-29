---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser
---
{% raw %}

# Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser

## SYNOPSIS

Get default attributes for a codespace

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser [-Owner] <string> [-Repo] <string>
 [-Ref <string>] [-ClientIp <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodespacePreFlightWithRepoForAuthenticatedUser

## DESCRIPTION

The Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser cmdlet invokes the GET method of the /repos/{owner}/{repo}/codespaces/new endpoint (Get default attributes for a codespace)

Gets the default attributes for codespaces created by the user with the repository.

OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/codespaces/new
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/codespaces/new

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

### -ClientIp

An alternative IP for default location auto-detection, such as when proxying a request.

Query parameter [ client_ip ]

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

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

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

### -Ref

The branch or commit to check for a default devcontainer path.
If not specified, the default branch will be checked.

Query parameter [ ref ]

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

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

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

OperationId: codespaces/pre-flight-with-repo-for-authenticated-user
Category: codespaces / codespaces


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-default-attributes-for-a-codespace
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser.html)
- [https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-default-attributes-for-a-codespace
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser.html]()
{% endraw %}
