---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueApproveSuggestion.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: New-GitHubIssueApproveSuggestion
---
{% raw %}

# New-GitHubIssueApproveSuggestion

## SYNOPSIS

Approve an issue suggestion

## SYNTAX

### __AllParameterSets

```
New-GitHubIssueApproveSuggestion [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 [-SuggestionId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewIssueApproveSuggestion

## DESCRIPTION

The New-GitHubIssueApproveSuggestion cmdlet invokes the POST method of the /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/approve endpoint (Approve an issue suggestion)

Approves a pending suggestion on an issue.
Applies the proposed change (creating the corresponding timeline event), transitions the suggestion to 'approved', and dismisses any competing pending suggestions for the same change.

Requires triage access to the repository.
Approving a suggestion also requires permission to perform the change it applies (for example, setting the issue type, adding a label or assignee, or closing the issue); this only affects fine-grained access tokens and GitHub Apps whose permissions are narrower than the triage role.
This endpoint only supports issues, not pull requests.

Endpoint: POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/approve
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubIssueApproveSuggestion -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -SuggestionId 1
```

Invokes POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/approve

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

### -SuggestionId

The unique identifier of the suggestion.

Path parameter [ suggestion_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: issues/approve-suggestion
Category: issues / issues


## RELATED LINKS

- [](https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#approve-an-issue-suggestion
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueApproveSuggestion.html)
- [https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#approve-an-issue-suggestion
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueApproveSuggestion.html]()
{% endraw %}
