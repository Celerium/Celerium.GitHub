---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsWorkflowDispatch.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: New-GitHubActionsWorkflowDispatch
---
{% raw %}

# New-GitHubActionsWorkflowDispatch

## SYNOPSIS

Create a workflow dispatch event

## SYNTAX

### Default (Default)

```
New-GitHubActionsWorkflowDispatch [-Owner] <string> [-Repo] <string> [-WorkflowId] <Object>
 -Ref <string> [-Inputs <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubActionsWorkflowDispatch [-Owner] <string> [-Repo] <string> [-WorkflowId] <Object>
 -Body <Object> [-Ref <string>] [-Inputs <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewActionsWorkflowDispatch

## DESCRIPTION

The New-GitHubActionsWorkflowDispatch cmdlet invokes the POST method of the /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches endpoint (Create a workflow dispatch event)

You can use this endpoint to manually trigger a GitHub Actions workflow run.
You can replace 'workflow_id' with the workflow file name.
For example, you could use 'main.yaml'.

You must configure your GitHub Actions workflow to run when the 'workflow_dispatch' webhook (/developers/webhooks-and-events/webhook-events-and-payloads#workflow_dispatch) event occurs.
The 'inputs' are configured in the workflow file.
For more information about how to configure the 'workflow_dispatch' event in the workflow file, see "Events that trigger workflows (/actions/reference/events-that-trigger-workflows#workflow_dispatch)."

OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: POST /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubActionsWorkflowDispatch -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' } -Ref 'topic-branch' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches

### EXAMPLE 2

```powershell
New-GitHubActionsWorkflowDispatch -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' } -Body @{ ref = 'topic-branch' }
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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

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

### -Inputs

Input keys and values configured in the workflow file.
The maximum number of properties is 25.
Any default properties configured in the workflow file will be used when 'inputs' are omitted.

```yaml
Type: System.Object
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

### -Ref

The git reference for the workflow.
The reference can be a branch or tag name.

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

### -WorkflowId

The ID of the workflow.
You can also pass the workflow file name as a string.

Path parameter [ workflow_id ]

```yaml
Type: System.Object
DefaultValue: ''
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

### System.Object

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: actions/create-workflow-dispatch
Category: actions / workflows


## RELATED LINKS

- [](https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#create-a-workflow-dispatch-event
https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsWorkflowDispatch.html)
- [https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#create-a-workflow-dispatch-event
https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsWorkflowDispatch.html]()
{% endraw %}
