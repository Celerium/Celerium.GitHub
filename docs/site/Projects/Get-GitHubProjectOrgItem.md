---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectOrgItem.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Projects
PlatyPS schema version: 2024-05-01
title: Get-GitHubProjectOrgItem
---
{% raw %}

# Get-GitHubProjectOrgItem

## SYNOPSIS

Get an item for an organization owned project

## SYNTAX

### __AllParameterSets

```
Get-GitHubProjectOrgItem [-Org] <string> [-ProjectNumber] <long> [-ItemId] <long> [-Fields <Object>]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHProjectOrgItem

## DESCRIPTION

The Get-GitHubProjectOrgItem cmdlet invokes the GET method of the /orgs/{org}/projectsV2/{project_number}/items/{item_id} endpoint (Get an item for an organization owned project)

Get a specific item from an organization-owned project.

Endpoint: GET /orgs/{org}/projectsV2/{project_number}/items/{item_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubProjectOrgItem -Org 'github' -ProjectNumber 1 -ItemId 1
```

Invokes GET /orgs/{org}/projectsV2/{project_number}/items/{item_id}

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

### -Fields

Limit results to specific fields, by their IDs.
If not specified, the title field will be returned.

Example: fields[]=123&fields[]=456&fields[]=789 or fields=123,456,789

Query parameter [ fields ]

```yaml
Type: System.Object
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

### -ItemId

The unique identifier of the project item.

Path parameter [ item_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: projects/get-org-item
Category: projects / items


## RELATED LINKS

- [](https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#get-an-item-for-an-organization-owned-project
https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectOrgItem.html)
- [https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#get-an-item-for-an-organization-owned-project
https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectOrgItem.html]()
{% endraw %}
