---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectFieldForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Projects
PlatyPS schema version: 2024-05-01
title: Get-GitHubProjectFieldForOrg
---
{% raw %}

# Get-GitHubProjectFieldForOrg

## SYNOPSIS

Get project field for organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubProjectFieldForOrg [-Org] <string> [-ProjectNumber] <long> [-FieldId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHProjectFieldForOrg

## DESCRIPTION

The Get-GitHubProjectFieldForOrg cmdlet invokes the GET method of the /orgs/{org}/projectsV2/{project_number}/fields/{field_id} endpoint (Get project field for organization)

Get a specific field for an organization-owned project.

Endpoint: GET /orgs/{org}/projectsV2/{project_number}/fields/{field_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubProjectFieldForOrg -Org 'github' -ProjectNumber 1 -FieldId 1
```

Invokes GET /orgs/{org}/projectsV2/{project_number}/fields/{field_id}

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

### -FieldId

The unique identifier of the field.

Path parameter [ field_id ]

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

OperationId: projects/get-field-for-org
Category: projects / fields


## RELATED LINKS

- [](https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#get-project-field-for-organization
https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectFieldForOrg.html)
- [https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#get-project-field-for-organization
https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectFieldForOrg.html]()
{% endraw %}
