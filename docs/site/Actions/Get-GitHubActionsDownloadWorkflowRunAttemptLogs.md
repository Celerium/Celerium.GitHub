---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadWorkflowRunAttemptLogs.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsDownloadWorkflowRunAttemptLogs
---
{% raw %}

# Get-GitHubActionsDownloadWorkflowRunAttemptLogs

## SYNOPSIS

Download workflow run attempt logs

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsDownloadWorkflowRunAttemptLogs [-Owner] <string> [-Repo] <string> [-RunId] <long>
 [-AttemptNumber] <long> [-OutFile <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsDownloadWorkflowRunAttemptLogs

## DESCRIPTION

The Get-GitHubActionsDownloadWorkflowRunAttemptLogs cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs endpoint (Download workflow run attempt logs)

Gets a redirect URL to download an archive of log files for a specific workflow run attempt.
This link expires after
1 minute.
Look for 'Location:' in the response header to find the URL for the download.

Anyone with read access to the repository can use this endpoint.

If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsDownloadWorkflowRunAttemptLogs -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -AttemptNumber 1
```

Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs

### EXAMPLE 2

```powershell
Get-GitHubActionsDownloadWorkflowRunAttemptLogs -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -AttemptNumber 1 -OutFile '.\download.bin'
```

Saves the downloaded content to a file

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

### -AttemptNumber

The attempt number of the workflow run.

Path parameter [ attempt_number ]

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

### -OutFile

The path of the file the downloaded content is saved to.
A file info object is returned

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

### -RunId

The unique identifier of the workflow run.

Path parameter [ run_id ]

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

OperationId: actions/download-workflow-run-attempt-logs
Category: actions / workflow-runs


## RELATED LINKS

- [](https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#download-workflow-run-attempt-logs
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadWorkflowRunAttemptLogs.html)
- [https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#download-workflow-run-attempt-logs
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadWorkflowRunAttemptLogs.html]()
{% endraw %}
