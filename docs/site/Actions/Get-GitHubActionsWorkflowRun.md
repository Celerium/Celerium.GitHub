---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRun.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsWorkflowRun
---
{% raw %}

# Get-GitHubActionsWorkflowRun

## SYNOPSIS

Get a workflow run

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsWorkflowRun [-Owner] <string> [-Repo] <string> [-RunId] <long>
 [-ExcludePullRequests] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsWorkflowRun

## DESCRIPTION

The Get-GitHubActionsWorkflowRun cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id} endpoint (Get a workflow run)

Gets a specific workflow run.

Anyone with read access to the repository can use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsWorkflowRun -Owner 'octocat' -Repo 'Hello-World' -RunId 1
```

Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}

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

### -ExcludePullRequests

If 'true' pull requests are omitted from the response (empty array).

Query parameter [ exclude_pull_requests ]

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

OperationId: actions/get-workflow-run
Category: actions / workflow-runs


## RELATED LINKS

- [](https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-a-workflow-run
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRun.html)
- [https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-a-workflow-run
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRun.html]()
{% endraw %}
