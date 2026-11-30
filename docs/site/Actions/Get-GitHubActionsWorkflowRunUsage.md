---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRunUsage.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsWorkflowRunUsage
---
{% raw %}

# Get-GitHubActionsWorkflowRunUsage

## SYNOPSIS

Get workflow run usage

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsWorkflowRunUsage [-Owner] <string> [-Repo] <string> [-RunId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsWorkflowRunUsage

## DESCRIPTION

The Get-GitHubActionsWorkflowRunUsage cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id}/timing endpoint (Get workflow run usage)

[!WARNING]
This endpoint is in the process of closing down.
Refer to "Actions Get workflow usage and Get workflow run usage endpoints closing down (https://github.blog/changelog/2025-02-02-actions-get-workflow-usage-and-get-workflow-run-usage-endpoints-closing-down/)" for more information.

Gets the number of billable minutes and total run time for a specific workflow run.
Billable minutes only apply to workflows in private repositories that use GitHub-hosted runners.
Usage is listed for each GitHub-hosted runner operating system in milliseconds.
Any job re-runs are also included in the usage.
The usage does not include the multiplier for macOS and Windows runners and is not rounded up to the nearest whole minute.
For more information, see "Managing billing for GitHub Actions (https://docs.github.com/github/setting-up-and-managing-billing-and-payments-on-github/managing-billing-for-github-actions)".

Anyone with read access to the repository can use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}/timing
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsWorkflowRunUsage -Owner 'octocat' -Repo 'Hello-World' -RunId 1
```

Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}/timing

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

OperationId: actions/get-workflow-run-usage
Category: actions / workflow-runs
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-workflow-run-usage
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRunUsage.html)
- [https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-workflow-run-usage
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRunUsage.html]()
{% endraw %}
