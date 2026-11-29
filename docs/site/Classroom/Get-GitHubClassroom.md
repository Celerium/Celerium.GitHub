---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Classroom/Get-GitHubClassroom.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Classroom
PlatyPS schema version: 2024-05-01
title: Get-GitHubClassroom
---
{% raw %}

# Get-GitHubClassroom

## SYNOPSIS

Closed - List classrooms

## SYNTAX

### __AllParameterSets

```
Get-GitHubClassroom [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHClassroom

## DESCRIPTION

The Get-GitHubClassroom cmdlet invokes the GET method of the /classrooms endpoint (Closed - List classrooms)

[!WARNING]
Closed notice: This operation is no longer available as of August 28, 2026.
For more information, see the GitHub Classroom sunset notice (https://gh.io/classroom-sunset).

Endpoint: GET /classrooms
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubClassroom
```

Invokes GET /classrooms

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### Objects with properties named like the path parameters can be piped to this function

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: classroom/list-classrooms
Category: classroom / classroom
Deprecated: this endpoint is deprecated by GitHub
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-classrooms
https://celerium.github.io/Celerium.GitHub/site/Classroom/Get-GitHubClassroom.html)
- [https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-classrooms
https://celerium.github.io/Celerium.GitHub/site/Classroom/Get-GitHubClassroom.html]()
{% endraw %}
