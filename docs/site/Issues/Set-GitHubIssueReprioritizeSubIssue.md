---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueReprioritizeSubIssue.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: Set-GitHubIssueReprioritizeSubIssue
---
{% raw %}

# Set-GitHubIssueReprioritizeSubIssue

## SYNOPSIS

Reprioritize sub-issue

## SYNTAX

### Default (Default)

```
Set-GitHubIssueReprioritizeSubIssue [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 -SubIssueId <long> [-AfterId <long>] [-BeforeId <long>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubIssueReprioritizeSubIssue [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 -Body <Object> [-SubIssueId <long>] [-AfterId <long>] [-BeforeId <long>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetIssueReprioritizeSubIssue

## DESCRIPTION

The Set-GitHubIssueReprioritizeSubIssue cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority endpoint (Reprioritize sub-issue)

You can use the REST API to reprioritize a sub-issue to a different position in the parent list.

Endpoint: PATCH /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubIssueReprioritizeSubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -SubIssueId 6 -Body @{ key = 'value' }
```

Invokes PATCH /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority

### EXAMPLE 2

```powershell
Set-GitHubIssueReprioritizeSubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ sub_issue_id = 6 }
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

### -AfterId

The id of the sub-issue to be prioritized after (either positional argument after OR before should be specified).

Body property [ after_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -BeforeId

The id of the sub-issue to be prioritized before (either positional argument after OR before should be specified).

Body property [ before_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -SubIssueId

The id of the sub-issue to reprioritize

Required unless -Body is used

Body property [ sub_issue_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: issues/reprioritize-sub-issue
Category: issues / sub-issues


## RELATED LINKS

- [](https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#reprioritize-sub-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueReprioritizeSubIssue.html)
- [https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#reprioritize-sub-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssueReprioritizeSubIssue.html]()
{% endraw %}
