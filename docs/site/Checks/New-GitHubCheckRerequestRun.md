---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheckRerequestRun.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Checks
PlatyPS schema version: 2024-05-01
title: New-GitHubCheckRerequestRun
---
{% raw %}

# New-GitHubCheckRerequestRun

## SYNOPSIS

Rerequest a check run

## SYNTAX

### __AllParameterSets

```
New-GitHubCheckRerequestRun [-Owner] <string> [-Repo] <string> [-CheckRunId] <long>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCheckRerequestRun

## DESCRIPTION

The New-GitHubCheckRerequestRun cmdlet invokes the POST method of the /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest endpoint (Rerequest a check run)

Triggers GitHub to rerequest an existing check run, without pushing new code to a repository.
This endpoint will trigger the 'check_run' webhook (https://docs.github.com/webhooks/event-payloads/#check_run) event with the action 'rerequested'.
When a check run is 'rerequested', the 'status' of the check suite it belongs to is reset to 'queued' and the 'conclusion' is cleared.
The check run itself is not updated.
GitHub apps recieving the 'check_run' webhook (https://docs.github.com/webhooks/event-payloads/#check_run) with the 'rerequested' action should then decide if the check run should be reset or updated and call the update 'check_run' endpoint (https://docs.github.com/rest/checks/runs#update-a-check-run) to update the check_run if desired.

For more information about how to re-run GitHub Actions jobs, see "Re-run a job from a workflow run (https://docs.github.com/rest/actions/workflow-runs#re-run-a-job-from-a-workflow-run)".

Endpoint: POST /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCheckRerequestRun -Owner 'octocat' -Repo 'Hello-World' -CheckRunId 1
```

Invokes POST /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest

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

### -CheckRunId

The unique identifier of the check run.

Path parameter [ check_run_id ]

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

OperationId: checks/rerequest-run
Category: checks / runs


## RELATED LINKS

- [](https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#rerequest-a-check-run
https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheckRerequestRun.html)
- [https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#rerequest-a-check-run
https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheckRerequestRun.html]()
{% endraw %}
