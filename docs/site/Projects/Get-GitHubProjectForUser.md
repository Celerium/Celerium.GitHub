---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Projects
PlatyPS schema version: 2024-05-01
title: Get-GitHubProjectForUser
---
{% raw %}

# Get-GitHubProjectForUser

## SYNOPSIS

Get project for user

## SYNTAX

### __AllParameterSets

```
Get-GitHubProjectForUser [-Username] <string> [-ProjectNumber] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHProjectForUser

## DESCRIPTION

The Get-GitHubProjectForUser cmdlet invokes the GET method of the /users/{username}/projectsV2/{project_number} endpoint (Get project for user)

Get a specific user-owned project.

Endpoint: GET /users/{username}/projectsV2/{project_number}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubProjectForUser -Username 'octocat' -ProjectNumber 1
```

Invokes GET /users/{username}/projectsV2/{project_number}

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

### -ProjectNumber

The project's number.

Path parameter [ project_number ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Username

The handle for the GitHub user account.

Path parameter [ username ]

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: projects/get-for-user
Category: projects / projects


## RELATED LINKS

- [](https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#get-project-for-user
https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectForUser.html)
- [https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#get-project-for-user
https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectForUser.html]()
{% endraw %}
