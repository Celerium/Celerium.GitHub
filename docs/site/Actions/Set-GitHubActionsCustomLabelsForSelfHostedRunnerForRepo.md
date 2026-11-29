---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo
---
{% raw %}

# Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo

## SYNOPSIS

Set custom labels for a self-hosted runner for a repository

## SYNTAX

### Default (Default)

```
Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo [-Owner] <string> [-Repo] <string>
 [-RunnerId] <long> -Labels <string[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo [-Owner] <string> [-Repo] <string>
 [-RunnerId] <long> -Body <Object> [-Labels <string[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActionsCustomLabelsForSelfHostedRunnerForRepo

## DESCRIPTION

The Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo cmdlet invokes the PUT method of the /repos/{owner}/{repo}/actions/runners/{runner_id}/labels endpoint (Set custom labels for a self-hosted runner for a repository)

Remove all previous custom labels and set the new custom labels for a specific
self-hosted runner configured in a repository.

Authenticated users must have admin access to the repository to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: PUT /repos/{owner}/{repo}/actions/runners/{runner_id}/labels
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo -Owner 'octocat' -Repo 'Hello-World' -RunnerId 1 -Labels 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes PUT /repos/{owner}/{repo}/actions/runners/{runner_id}/labels

### EXAMPLE 2

```powershell
Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo -Owner 'octocat' -Repo 'Hello-World' -RunnerId 1 -Body @{ labels = 'value1', 'value2' }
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

### -Labels

The names of the custom labels to set for the runner.
You can pass an empty array to remove all custom labels.

Required unless -Body is used

```yaml
Type: System.String[]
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

OperationId: actions/set-custom-labels-for-self-hosted-runner-for-repo
Category: actions / self-hosted-runners


## RELATED LINKS

- [](https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#set-custom-labels-for-a-self-hosted-runner-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo.html)
- [https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#set-custom-labels-for-a-self-hosted-runner-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsCustomLabelsForSelfHostedRunnerForRepo.html]()
{% endraw %}
