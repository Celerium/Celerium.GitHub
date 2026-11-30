---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsEnvironmentVariable.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsEnvironmentVariable
---
{% raw %}

# Get-GitHubActionsEnvironmentVariable

## SYNOPSIS

Get an environment variable

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsEnvironmentVariable [-Owner] <string> [-Repo] <string> [-EnvironmentName] <string>
 [-Name] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsEnvironmentVariable

## DESCRIPTION

The Get-GitHubActionsEnvironmentVariable cmdlet invokes the GET method of the /repos/{owner}/{repo}/environments/{environment_name}/variables/{name} endpoint (Get an environment variable)

Gets a specific variable in an environment.

Authenticated users must have collaborator access to a repository to create, update, or read variables.

OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Name '<name>'
```

Invokes GET /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}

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

### -EnvironmentName

The name of the environment.
The name must be URL encoded.
For example, any slashes in the name must be replaced with '%2F'.

Path parameter [ environment_name ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Name

The name of the variable.

Path parameter [ name ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

OperationId: actions/get-environment-variable
Category: actions / variables


## RELATED LINKS

- [](https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#get-an-environment-variable
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsEnvironmentVariable.html)
- [https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#get-an-environment-variable
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsEnvironmentVariable.html]()
{% endraw %}
