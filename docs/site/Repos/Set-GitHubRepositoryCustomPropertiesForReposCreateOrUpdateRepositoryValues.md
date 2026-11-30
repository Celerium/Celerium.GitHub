---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues
---
{% raw %}

# Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues

## SYNOPSIS

Create or update custom property values for a repository

## SYNTAX

### Default (Default)

```
Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues [-Owner] <string>
 [-Repo] <string> -Properties <Object[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues [-Owner] <string>
 [-Repo] <string> -Body <Object> [-Properties <Object[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues

## DESCRIPTION

The Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/properties/values endpoint (Create or update custom property values for a repository)

Create new or update existing custom property values for a repository.
Using a value of 'null' for a custom property will remove or 'unset' the property value from the repository.

Repository admins and other users with the repository-level "edit custom property values" fine-grained permission can use this endpoint.

Endpoint: PATCH /repos/{owner}/{repo}/properties/values
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues -Owner 'octocat' -Repo 'Hello-World' -Properties @(@{ key = 'value' }) -Body @{ key = 'value' }
```

Invokes PATCH /repos/{owner}/{repo}/properties/values

### EXAMPLE 2

```powershell
Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues -Owner 'octocat' -Repo 'Hello-World' -Body @{ properties = @(@{ key = 'value' }) }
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

### -Properties

A list of custom property names and associated values to apply to the repositories.

Required unless -Body is used

```yaml
Type: System.Object[]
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

OperationId: repos/custom-properties-for-repos-create-or-update-repository-values
Category: repos / custom-properties


## RELATED LINKS

- [](https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues.html)
- [https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues.html]()
{% endraw %}
