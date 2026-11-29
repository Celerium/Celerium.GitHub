---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Reactions/Get-GitHubReactionForIssue.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Reactions
PlatyPS schema version: 2024-05-01
title: Get-GitHubReactionForIssue
---
{% raw %}

# Get-GitHubReactionForIssue

## SYNOPSIS

List reactions for an issue

## SYNTAX

### __AllParameterSets

```
Get-GitHubReactionForIssue [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 [-Content <string>] [-PerPage <long>] [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHReactionForIssue

## DESCRIPTION

The Get-GitHubReactionForIssue cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/{issue_number}/reactions endpoint (List reactions for an issue)

List the reactions to an issue (https://docs.github.com/rest/issues/issues#get-an-issue).

Endpoint: GET /repos/{owner}/{repo}/issues/{issue_number}/reactions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubReactionForIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1
```

Invokes GET /repos/{owner}/{repo}/issues/{issue_number}/reactions

### EXAMPLE 2

```powershell
Get-GitHubReactionForIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -AllResults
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

### -Content

Returns a single reaction type (https://docs.github.com/rest/reactions/reactions#about-reactions).
Omit this parameter to list all reactions to an issue.

Query parameter [ content ]

Allowed values:
'+1', '-1', 'laugh', 'confused', 'heart', 'hooray', 'rocket', 'eyes'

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

OperationId: reactions/list-for-issue
Category: reactions / reactions


## RELATED LINKS

- [](https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-an-issue
https://celerium.github.io/Celerium.GitHub/site/Reactions/Get-GitHubReactionForIssue.html)
- [https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-an-issue
https://celerium.github.io/Celerium.GitHub/site/Reactions/Get-GitHubReactionForIssue.html]()
{% endraw %}
