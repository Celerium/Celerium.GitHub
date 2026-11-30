---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationIssueField.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: New-GitHubOrganizationIssueField
---
{% raw %}

# New-GitHubOrganizationIssueField

## SYNOPSIS

Create issue field for an organization

## SYNTAX

### Default (Default)

```
New-GitHubOrganizationIssueField [-Org] <string> -Name <string> -DataType <string>
 [-Description <string>] [-Visibility <string>] [-BodyOptions <Object[]>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubOrganizationIssueField [-Org] <string> -Body <Object> [-Name <string>]
 [-DataType <string>] [-Description <string>] [-Visibility <string>] [-BodyOptions <Object[]>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewOrganizationIssueField

## DESCRIPTION

The New-GitHubOrganizationIssueField cmdlet invokes the POST method of the /orgs/{org}/issue-fields endpoint (Create issue field for an organization)

Creates a new issue field for an organization.

You can find out more about issue fields in Managing issue fields in an organization (https://docs.github.com/issues/tracking-your-work-with-issues/using-issues/managing-issue-fields-in-an-organization).

To use this endpoint, the authenticated user must be an administrator for the organization.
OAuth app tokens and
personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: POST /orgs/{org}/issue-fields
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubOrganizationIssueField -Org 'github' -Name 'Priority' -DataType 'text' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/issue-fields

### EXAMPLE 2

```powershell
New-GitHubOrganizationIssueField -Org 'github' -Body @{ name = 'Priority' }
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

### -BodyOptions

Options for select fields.
Required when data_type is 'single_select' or 'multi_select'.

Body property [ options ]

```yaml
Type: System.Object[]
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

### -DataType

The data type of the issue field.

Required unless -Body is used

Body property [ data_type ]

Allowed values:
'text', 'date', 'single_select', 'multi_select', 'number'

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

### -Description

Description of the issue field.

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

### -Name

Name of the issue field.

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

### -Visibility

The visibility of the issue field.
Can be 'restricted' (visible to organization members and to collaborators on the repository the field is read through) or 'all' (visible to all users who can see issues).
'organization_members_only' is deprecated.
Use 'restricted' instead.
Removal will be announced for a future REST API version; existing REST API versions will continue to support this value.
Only used when the visibility settings feature is enabled.
Defaults to 'organization_members_only'.

Allowed values:
'organization_members_only', 'all', 'restricted'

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

OperationId: orgs/create-issue-field
Category: orgs / issue-fields


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#create-issue-field-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationIssueField.html)
- [https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#create-issue-field-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationIssueField.html]()
{% endraw %}
