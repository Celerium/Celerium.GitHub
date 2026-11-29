---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueFieldValues.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: Set-GitHubIssueFieldValues
---
{% raw %}

# Set-GitHubIssueFieldValues

## SYNOPSIS

Set issue field values for an issue

## SYNTAX

### __AllParameterSets

```
Set-GitHubIssueFieldValues [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 [-IssueFieldValues <Object[]>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetIssueFieldValues

## DESCRIPTION

The Set-GitHubIssueFieldValues cmdlet invokes the PUT method of the /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values endpoint (Set issue field values for an issue)

Set custom field values for an issue, replacing any existing values.
You can set values for issue fields that have been defined for the repository's owner.

This endpoint supports the following field data types:
- 'text': String values for text fields
- 'single_select': Option names for single-select fields (must match an existing option name)
- 'number': Numeric values for number fields
- 'date': ISO 8601 date strings for date fields

This operation will replace all existing field values with the provided ones.
If you want to add field values without replacing existing ones, use the 'POST' endpoint instead.

Only users with push access to the repository can set issue field values.
If you don't have the proper permissions, you'll receive a '403 Forbidden' response.

This endpoint triggers notifications (https://docs.github.com/github/managing-subscriptions-and-notifications-on-github/about-notifications).
Creating content too quickly using this endpoint may result in secondary rate limiting.
For more information, see "Rate limits for the API (https://docs.github.com/rest/using-the-rest-api/rate-limits-for-the-rest-api#about-secondary-rate-limits)"
and "Best practices for using the REST API (https://docs.github.com/rest/guides/best-practices-for-using-the-rest-api)."

Endpoint: PUT /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubIssueFieldValues -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1
```

Invokes PUT /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values

### EXAMPLE 2

```powershell
Set-GitHubIssueFieldValues -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ issue_field_values = @(@{ key = 'value' }) }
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

### -IssueFieldValues

An array of issue field values to set for this issue.
Each field value must include the field ID and the value to set.
All existing field values will be replaced.

Body property [ issue_field_values ]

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

### -IssueNumber

The number that identifies the issue.

Path parameter [ issue_number ]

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: issues/set-issue-field-values
Category: issues / issue-field-values


## RELATED LINKS

- [](https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#set-issue-field-values-for-an-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueFieldValues.html)
- [https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#set-issue-field-values-for-an-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueFieldValues.html]()
{% endraw %}
