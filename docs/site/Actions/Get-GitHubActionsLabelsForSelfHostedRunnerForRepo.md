---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsLabelsForSelfHostedRunnerForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsLabelsForSelfHostedRunnerForRepo
---
{% raw %}

# Get-GitHubActionsLabelsForSelfHostedRunnerForRepo

## SYNOPSIS

List labels for a self-hosted runner for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsLabelsForSelfHostedRunnerForRepo [-Owner] <string> [-Repo] <string>
 [-RunnerId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsLabelsForSelfHostedRunnerForRepo

## DESCRIPTION

The Get-GitHubActionsLabelsForSelfHostedRunnerForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runners/{runner_id}/labels endpoint (List labels for a self-hosted runner for a repository)

Lists all labels for a self-hosted runner configured in a repository.

Authenticated users must have admin access to the repository to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/actions/runners/{runner_id}/labels
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsLabelsForSelfHostedRunnerForRepo -Owner 'octocat' -Repo 'Hello-World' -RunnerId 1
```

Invokes GET /repos/{owner}/{repo}/actions/runners/{runner_id}/labels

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

### -RunnerId

Unique identifier of the self-hosted runner.

Path parameter [ runner_id ]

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

OperationId: actions/list-labels-for-self-hosted-runner-for-repo
Category: actions / self-hosted-runners


## RELATED LINKS

- [](https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-labels-for-a-self-hosted-runner-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsLabelsForSelfHostedRunnerForRepo.html)
- [https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-labels-for-a-self-hosted-runner-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsLabelsForSelfHostedRunnerForRepo.html]()
{% endraw %}
