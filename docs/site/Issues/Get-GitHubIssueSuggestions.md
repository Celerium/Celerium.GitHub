---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueSuggestions.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: Get-GitHubIssueSuggestions
---
{% raw %}

# Get-GitHubIssueSuggestions

## SYNOPSIS

List issue suggestions

## SYNTAX

### __AllParameterSets

```
Get-GitHubIssueSuggestions [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 [-State <string>] [-Action <string>] [-PerPage <long>] [-Page <long>] [-AllResults]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHIssueSuggestions

## DESCRIPTION

The Get-GitHubIssueSuggestions cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/{issue_number}/suggestions endpoint (List issue suggestions)

Lists the suggestions on an issue.
A suggestion is an agent-proposed change to an issue's type, labels, fields, assignees, or closed state that a maintainer can approve or dismiss.

By default only pending suggestions are returned.
Use 'state=all' to return suggestions in every state, or 'state=<state>' to filter to a single state.
Use 'action=<action>' to return only suggestions for a specific change.

This endpoint is only available while the issue suggestions feature is enabled for the repository, and only supports issues, not pull requests.

Requires triage access to the repository.

Endpoint: GET /repos/{owner}/{repo}/issues/{issue_number}/suggestions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubIssueSuggestions -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1
```

Invokes GET /repos/{owner}/{repo}/issues/{issue_number}/suggestions

### EXAMPLE 2

```powershell
Get-GitHubIssueSuggestions -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -AllResults
```

Returns the items of every page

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

### -Action

Filter suggestions by the change they propose.

Query parameter [ action ]

Allowed values:
'set_type', 'add_label', 'add_field', 'add_assignee', 'close_issue'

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

### -AllResults

Follows the pagination links & returns the items of every page.
100 items are requested per page unless the per page parameter is used

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -Page

The page number of the results to fetch.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ page ]

Default value: 1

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

### -PerPage

The number of results per page (max 100).
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ per_page ]

Default value: 30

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

### -State

Filter suggestions by their state.

Query parameter [ state ]

Default value: pending

Allowed values:
'pending', 'applied', 'approved', 'dismissed', 'replaced', 'invalidated', 'all'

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

### System.String

{{ Fill in the Description }}

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: issues/list-suggestions
Category: issues / issues


## RELATED LINKS

- [](https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issue-suggestions
https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueSuggestions.html)
- [https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issue-suggestions
https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueSuggestions.html]()
{% endraw %}
