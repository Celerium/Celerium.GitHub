---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/AgentTasks/Get-GitHubAgentTaskTaskById.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: AgentTasks
PlatyPS schema version: 2024-05-01
title: Get-GitHubAgentTaskTaskById
---
{% raw %}

# Get-GitHubAgentTaskTaskById

## SYNOPSIS

Get a task by ID

## SYNTAX

### __AllParameterSets

```
Get-GitHubAgentTaskTaskById [-TaskId] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAgentTaskTaskById

## DESCRIPTION

The Get-GitHubAgentTaskTaskById cmdlet invokes the GET method of the /agents/tasks/{task_id} endpoint (Get a task by ID)

[!NOTE]
This endpoint is in public preview and is subject to change.

Returns a task by ID with its associated sessions

Fine-grained access tokens for "Get a task by ID"

This endpoint works with the following fine-grained token types:

- GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
- Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

The fine-grained token must have the following permission set:

- "Agent tasks" repository permissions (read)

GitHub App installation access tokens are not supported for this endpoint.

Endpoint: GET /agents/tasks/{task_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /agents/tasks/{task_id}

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

### -TaskId

The unique identifier of the task.

Path parameter [ task_id ]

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: agent-tasks/get-task-by-id
Category: agent-tasks / agent-tasks


## RELATED LINKS

- [](https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#get-a-task-by-id
https://celerium.github.io/Celerium.GitHub/site/AgentTasks/Get-GitHubAgentTaskTaskById.html)
- [https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#get-a-task-by-id
https://celerium.github.io/Celerium.GitHub/site/AgentTasks/Get-GitHubAgentTaskTaskById.html]()
{% endraw %}
