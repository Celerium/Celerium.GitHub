---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/AgentTasks/New-GitHubAgentTaskTaskInRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: AgentTasks
PlatyPS schema version: 2024-05-01
title: New-GitHubAgentTaskTaskInRepo
---
{% raw %}

# New-GitHubAgentTaskTaskInRepo

## SYNOPSIS

Start a task

## SYNTAX

### Default (Default)

```
New-GitHubAgentTaskTaskInRepo [-Owner] <string> [-Repo] <string> -Prompt <string> [-Model <string>]
 [-CustomAgent <string>] [-CreatePullRequest] [-BaseRef <string>] [-HeadRef <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubAgentTaskTaskInRepo [-Owner] <string> [-Repo] <string> -Body <Object> [-Prompt <string>]
 [-Model <string>] [-CustomAgent <string>] [-CreatePullRequest] [-BaseRef <string>]
 [-HeadRef <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewAgentTaskTaskInRepo

## DESCRIPTION

The New-GitHubAgentTaskTaskInRepo cmdlet invokes the POST method of the /agents/repos/{owner}/{repo}/tasks endpoint (Start a task)

[!NOTE]
This endpoint is in public preview and is subject to change.

Starts a new Copilot cloud agent task for a repository.

This endpoint is only available to users with a Copilot Business or Copilot Enterprise subscription.

Fine-grained access tokens for "Start a task"

This endpoint works with the following fine-grained token types:

- GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
- Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

The fine-grained token must have the following permission set:

- "Agent tasks" repository permissions (read and write)

GitHub App installation access tokens are not supported for this endpoint.

Endpoint: POST /agents/repos/{owner}/{repo}/tasks
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubAgentTaskTaskInRepo -Owner 'octocat' -Repo 'Hello-World' -Prompt 'Fix the login button on the homepage' -Body @{ key = 'value' }
```

Invokes POST /agents/repos/{owner}/{repo}/tasks

### EXAMPLE 2

```powershell
New-GitHubAgentTaskTaskInRepo -Owner 'octocat' -Repo 'Hello-World' -Body @{ prompt = 'Fix the login button on the homepage' }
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

### -BaseRef

Base ref for new branch/PR

Body property [ base_ref ]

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values
The task creation parameters, including the user's prompt and optional agent settings.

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

### -CreatePullRequest

Whether to create a PR.

Body property [ create_pull_request ]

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

### -CustomAgent

Optional identifier for a custom agent to use for this task.
Use the custom agent's filename without the extension - for example, for a '.github/agents/performance-optimizer.agent.md' custom agent, use 'performance-optimizer'.

Body property [ custom_agent ]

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

### -HeadRef

Head ref for existing branch/PR.
If provided with 'base_ref', the agent looks up open PR context for 'head_ref' targeting 'base_ref' and commits to 'head_ref' instead of creating a new branch.

Body property [ head_ref ]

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

### -Model

The model to use for this task.
The allowed models may change over time and depend on the user's GitHub Copilot plan and organization policies.
Currently supported values: 'claude-sonnet-4.6', 'claude-opus-4.6', 'gpt-5.2-codex', 'gpt-5.3-codex', 'gpt-5.4', 'claude-sonnet-4.5', 'claude-opus-4.5'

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

### -Prompt

The user's prompt for the agent

Required unless -Body is used

```yaml
Type: System.String
DefaultValue: ''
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

### -Repo

The name of the repository.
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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: agent-tasks/create-task-in-repo
Category: agent-tasks / agent-tasks


## RELATED LINKS

- [](https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#start-a-task
https://celerium.github.io/Celerium.GitHub/site/AgentTasks/New-GitHubAgentTaskTaskInRepo.html)
- [https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#start-a-task
https://celerium.github.io/Celerium.GitHub/site/AgentTasks/New-GitHubAgentTaskTaskInRepo.html]()
{% endraw %}
