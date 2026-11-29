---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflow.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsWorkflow
---
{% raw %}

# Get-GitHubActionsWorkflow

## SYNOPSIS

Get a workflow

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsWorkflow [-Owner] <string> [-Repo] <string> [-WorkflowId] <Object>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsWorkflow

## DESCRIPTION

The Get-GitHubActionsWorkflow cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/workflows/{workflow_id} endpoint (Get a workflow)

Gets a specific workflow.
You can replace 'workflow_id' with the workflow
file name.
For example, you could use 'main.yaml'.

Anyone with read access to the repository can use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

Endpoint: GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsWorkflow -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' }
```

Invokes GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}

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

OperationId: actions/get-workflow
Category: actions / workflows


## RELATED LINKS

- [](https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#get-a-workflow
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflow.html)
- [https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#get-a-workflow
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflow.html]()
{% endraw %}
