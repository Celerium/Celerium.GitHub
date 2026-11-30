---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryUsingTemplate.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryUsingTemplate
---
{% raw %}

# New-GitHubRepositoryUsingTemplate

## SYNOPSIS

Create a repository using a template

## SYNTAX

### Default (Default)

```
New-GitHubRepositoryUsingTemplate [-TemplateOwner] <string> [-TemplateRepo] <string> -Name <string>
 [-Owner <string>] [-Description <string>] [-IncludeAllBranches] [-Private] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubRepositoryUsingTemplate [-TemplateOwner] <string> [-TemplateRepo] <string> -Body <Object>
 [-Name <string>] [-Owner <string>] [-Description <string>] [-IncludeAllBranches] [-Private]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryUsingTemplate

## DESCRIPTION

The New-GitHubRepositoryUsingTemplate cmdlet invokes the POST method of the /repos/{template_owner}/{template_repo}/generate endpoint (Create a repository using a template)

Creates a new repository using a repository template.
Use the 'template_owner' and 'template_repo' route parameters to specify the repository to use as the template.
If the repository is not public, the authenticated user must own or be a member of an organization that owns the repository.
To check if a repository is available to use as a template, get the repository's information using the Get a repository (https://docs.github.com/rest/repos/repos#get-a-repository) endpoint and check that the 'is_template' key is 'true'.

OAuth app tokens and personal access tokens (classic) need the 'public_repo' or 'repo' scope to create a public repository, and 'repo' scope to create a private repository.

Endpoint: POST /repos/{template_owner}/{template_repo}/generate
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -TemplateRepo '<template_repo>' -Name 'Hello-World' -Body @{ key = 'value' }
```

Invokes POST /repos/{template_owner}/{template_repo}/generate

### EXAMPLE 2

```powershell
' -TemplateRepo '<template_repo>' -Body @{ name = 'Hello-World' }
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

### -Description

A short description of the new repository.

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

### -IncludeAllBranches

Set to 'true' to include the directory structure and files from all branches in the template repository, and not just the default branch.
Default: 'false'.

Body property [ include_all_branches ]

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

### -Name

The name of the new repository.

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

The organization or person who will own the new repository.
To create a new repository in an organization, the authenticated user must be a member of the specified organization.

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

### -Private

Either 'true' to create a new private repository or 'false' to create a new public one.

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

### -TemplateOwner

The account owner of the template repository.
The name is not case sensitive.

Path parameter [ template_owner ]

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

### -TemplateRepo

The name of the template repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ template_repo ]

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

OperationId: repos/create-using-template
Category: repos / repos


## RELATED LINKS

- [](https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template
https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryUsingTemplate.html)
- [https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template
https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryUsingTemplate.html]()
{% endraw %}
