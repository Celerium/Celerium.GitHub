---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadStepLogsForWorkflowRunJob.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsDownloadStepLogsForWorkflowRunJob
---
{% raw %}

# Get-GitHubActionsDownloadStepLogsForWorkflowRunJob

## SYNOPSIS

Download step logs for a workflow run job

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsDownloadStepLogsForWorkflowRunJob [-Owner] <string> [-Repo] <string>
 [-JobId] <long> [-StepNumber] <long> [-OutFile <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsDownloadStepLogsForWorkflowRunJob

## DESCRIPTION

The Get-GitHubActionsDownloadStepLogsForWorkflowRunJob cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs endpoint (Download step logs for a workflow run job)

Gets a redirect URL to download a plain text file of logs for a specific step of a workflow job.
This link expires after
1 minute.
Look for 'Location:' in the response header to find the URL for the download.

This endpoint is intended for selective retrieval of one step.
To download complete job logs, use the
job logs endpoint (https://docs.github.com/rest/actions/workflow-jobs#download-job-logs-for-a-workflow-run).

Anyone with read access to the repository can use this endpoint.

If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsDownloadStepLogsForWorkflowRunJob -Owner 'octocat' -Repo 'Hello-World' -JobId 1 -StepNumber 1
```

Invokes GET /repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs

### EXAMPLE 2

```powershell
Get-GitHubActionsDownloadStepLogsForWorkflowRunJob -Owner 'octocat' -Repo 'Hello-World' -JobId 1 -StepNumber 1 -OutFile '.\download.bin'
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

### -JobId

The unique identifier of the job.

Path parameter [ job_id ]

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

### -StepNumber

The number assigned to the step, as shown in the 'number' field of the workflow job's 'steps' array.

Path parameter [ step_number ]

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

OperationId: actions/download-step-logs-for-workflow-run-job
Category: actions / workflow-jobs


## RELATED LINKS

- [](https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#download-step-logs-for-a-workflow-run-job
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadStepLogsForWorkflowRunJob.html)
- [https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#download-step-logs-for-a-workflow-run-job
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadStepLogsForWorkflowRunJob.html]()
{% endraw %}
