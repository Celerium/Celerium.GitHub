---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/DeployKeys/New-GitHubRepositoryDeployKey.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: DeployKeys
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryDeployKey
---
{% raw %}

# New-GitHubRepositoryDeployKey

## SYNOPSIS

Create a deploy key

## SYNTAX

### Default (Default)

```
New-GitHubRepositoryDeployKey [-Owner] <string> [-Repo] <string> -Key <string> [-Title <string>]
 [-ReadOnly] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubRepositoryDeployKey [-Owner] <string> [-Repo] <string> -Body <Object> [-Key <string>]
 [-Title <string>] [-ReadOnly] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryDeployKey

## DESCRIPTION

The New-GitHubRepositoryDeployKey cmdlet invokes the POST method of the /repos/{owner}/{repo}/keys endpoint (Create a deploy key)

You can create a read-only deploy key.

Endpoint: POST /repos/{owner}/{repo}/keys
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubRepositoryDeployKey -Owner 'octocat' -Repo 'Hello-World' -Key 'ssh-rsa AAA...' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/keys

### EXAMPLE 2

```powershell
New-GitHubRepositoryDeployKey -Owner 'octocat' -Repo 'Hello-World' -Body @{ key = 'ssh-rsa AAA...' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Key

The contents of the key.

Required unless -Body is used

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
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

### -ReadOnly

If 'true', the key will only be able to read repository contents.
Otherwise, the key will be able to read and write.

Deploy keys with write access can perform the same actions as an organization member with admin access, or a collaborator on a personal repository.
For more information, see "Repository permission levels for an organization (https://docs.github.com/articles/repository-permission-levels-for-an-organization/)" and "Permission levels for a user account repository (https://docs.github.com/articles/permission-levels-for-a-user-account-repository/)."

Body property [ read_only ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -Title

A name for the key.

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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

OperationId: repos/create-deploy-key
Category: deploy-keys / deploy-keys


## RELATED LINKS

- [](https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#create-a-deploy-key
https://celerium.github.io/Celerium.GitHub/site/DeployKeys/New-GitHubRepositoryDeployKey.html)
- [https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#create-a-deploy-key
https://celerium.github.io/Celerium.GitHub/site/DeployKeys/New-GitHubRepositoryDeployKey.html]()
{% endraw %}
