---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationIssueType.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Remove-GitHubOrganizationIssueType
---
{% raw %}

# Remove-GitHubOrganizationIssueType

## SYNOPSIS

Delete issue type for an organization

## SYNTAX

### __AllParameterSets

```
Remove-GitHubOrganizationIssueType [-Org] <string> [-IssueTypeId] <long> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveOrganizationIssueType

## DESCRIPTION

The Remove-GitHubOrganizationIssueType cmdlet invokes the DELETE method of the /orgs/{org}/issue-types/{issue_type_id} endpoint (Delete issue type for an organization)

Deletes an issue type for an organization.

You can find out more about issue types in Managing issue types in an organization (https://docs.github.com/issues/tracking-your-work-with-issues/configuring-issues/managing-issue-types-in-an-organization).

To use this endpoint, the authenticated user must be an administrator for the organization.
OAuth app tokens and
personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: DELETE /orgs/{org}/issue-types/{issue_type_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubOrganizationIssueType -Org 'github' -IssueTypeId 1
```

Invokes DELETE /orgs/{org}/issue-types/{issue_type_id}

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

### -IssueTypeId

The unique identifier of the issue type.

Path parameter [ issue_type_id ]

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

OperationId: orgs/delete-issue-type
Category: orgs / issue-types


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#delete-issue-type-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationIssueType.html)
- [https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#delete-issue-type-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationIssueType.html]()
{% endraw %}
