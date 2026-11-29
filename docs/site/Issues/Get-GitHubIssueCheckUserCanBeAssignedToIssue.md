---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueCheckUserCanBeAssignedToIssue.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: Get-GitHubIssueCheckUserCanBeAssignedToIssue
---
{% raw %}

# Get-GitHubIssueCheckUserCanBeAssignedToIssue

## SYNOPSIS

Check if a user can be assigned to a issue

## SYNTAX

### __AllParameterSets

```
Get-GitHubIssueCheckUserCanBeAssignedToIssue [-Owner] <string> [-Repo] <string>
 [-IssueNumber] <long> [-Assignee] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHIssueCheckUserCanBeAssignedToIssue

## DESCRIPTION

The Get-GitHubIssueCheckUserCanBeAssignedToIssue cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee} endpoint (Check if a user can be assigned to a issue)

Checks if a user has permission to be assigned to a specific issue.

If the 'assignee' can be assigned to this issue, a '204' status code with no content is returned.

Otherwise a '404' status code is returned.

Endpoint: GET /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}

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

### -Assignee

The assignee value of the request

Path parameter [ assignee ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

OperationId: issues/check-user-can-be-assigned-to-issue
Category: issues / assignees
Boolean endpoint: returns $true for a 204 response & $false for a 404 response


## RELATED LINKS

- [](https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#check-if-a-user-can-be-assigned-to-a-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueCheckUserCanBeAssignedToIssue.html)
- [https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#check-if-a-user-can-be-assigned-to-a-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueCheckUserCanBeAssignedToIssue.html]()
{% endraw %}
