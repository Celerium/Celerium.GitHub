---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationIssueField.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Set-GitHubOrganizationIssueField
---
{% raw %}

# Set-GitHubOrganizationIssueField

## SYNOPSIS

Update issue field for an organization

## SYNTAX

### __AllParameterSets

```
Set-GitHubOrganizationIssueField [-Org] <string> [-IssueFieldId] <long> [-Name <string>]
 [-Description <string>] [-Visibility <string>] [-BodyOptions <Object[]>] [-Body <Object>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetOrganizationIssueField

## DESCRIPTION

The Set-GitHubOrganizationIssueField cmdlet invokes the PATCH method of the /orgs/{org}/issue-fields/{issue_field_id} endpoint (Update issue field for an organization)

Updates an issue field for an organization.

You can find out more about issue fields in Managing issue fields in an organization (https://docs.github.com/issues/tracking-your-work-with-issues/using-issues/managing-issue-fields-in-an-organization).

To use this endpoint, the authenticated user must be an administrator for the organization.
OAuth app tokens and
personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: PATCH /orgs/{org}/issue-fields/{issue_field_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubOrganizationIssueField -Org 'github' -IssueFieldId 1
```

Invokes PATCH /orgs/{org}/issue-fields/{issue_field_id}

### EXAMPLE 2

```powershell
Set-GitHubOrganizationIssueField -Org 'github' -IssueFieldId 1 -Body @{ name = 'Priority' }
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

### -BodyOptions

Options for select fields.
Only applicable when updating single_select or multi_select fields.
When provided, this array replaces the entire existing set of options rather than adding to or updating individual options.
To retain or update an existing option, include it in the array with its 'id'.
Options sent without an 'id' are treated as new options and may cause existing options to be deleted and recreated.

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

### -IssueFieldId

The unique identifier of the issue field.

Path parameter [ issue_field_id ]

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

### -Name

Name of the issue field.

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: orgs/update-issue-field
Category: orgs / issue-fields


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#update-issue-field-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationIssueField.html)
- [https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#update-issue-field-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationIssueField.html]()
{% endraw %}
