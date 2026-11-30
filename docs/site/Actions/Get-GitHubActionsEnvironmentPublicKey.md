---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsEnvironmentPublicKey.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsEnvironmentPublicKey
---
{% raw %}

# Get-GitHubActionsEnvironmentPublicKey

## SYNOPSIS

Get an environment public key

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsEnvironmentPublicKey [-Owner] <string> [-Repo] <string> [-EnvironmentName] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsEnvironmentPublicKey

## DESCRIPTION

The Get-GitHubActionsEnvironmentPublicKey cmdlet invokes the GET method of the /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key endpoint (Get an environment public key)

Get the public key for an environment, which you need to encrypt environment
secrets.
You need to encrypt a secret before you can create or update secrets.

Anyone with read access to the repository can use this endpoint.

If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key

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

OperationId: actions/get-environment-public-key
Category: actions / secrets


## RELATED LINKS

- [](https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-environment-public-key
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsEnvironmentPublicKey.html)
- [https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-environment-public-key
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsEnvironmentPublicKey.html]()
{% endraw %}
