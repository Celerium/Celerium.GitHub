---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueEvent.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: Get-GitHubIssueEvent
---
{% raw %}

# Get-GitHubIssueEvent

## SYNOPSIS

Get an issue event

## SYNTAX

### __AllParameterSets

```
Get-GitHubIssueEvent [-Owner] <string> [-Repo] <string> [-EventId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHIssueEvent

## DESCRIPTION

The Get-GitHubIssueEvent cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/events/{event_id} endpoint (Get an issue event)

Gets a single event by the event id.

Endpoint: GET /repos/{owner}/{repo}/issues/events/{event_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubIssueEvent -Owner 'octocat' -Repo 'Hello-World' -EventId 1
```

Invokes GET /repos/{owner}/{repo}/issues/events/{event_id}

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

### -EventId

The event_id value of the request

Path parameter [ event_id ]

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

OperationId: issues/get-event
Category: issues / events


## RELATED LINKS

- [](https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#get-an-issue-event
https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueEvent.html)
- [https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#get-an-issue-event
https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueEvent.html]()
{% endraw %}
