---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryRunnerSettings.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Dependabot
PlatyPS schema version: 2024-05-01
title: Set-GitHubDependabotRepositoryRunnerSettings
---
{% raw %}

# Set-GitHubDependabotRepositoryRunnerSettings

## SYNOPSIS

Set repository Dependabot runner settings

## SYNTAX

### Default (Default)

```
Set-GitHubDependabotRepositoryRunnerSettings [-Owner] <string> [-Repo] <string> -RunnerType <string>
 [-RunnerLabels <string[]>] [-RunnerGroup <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubDependabotRepositoryRunnerSettings [-Owner] <string> [-Repo] <string> -Body <Object>
 [-RunnerType <string>] [-RunnerLabels <string[]>] [-RunnerGroup <string>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetDependabotRepositoryRunnerSettings

## DESCRIPTION

The Set-GitHubDependabotRepositoryRunnerSettings cmdlet invokes the PUT method of the /repos/{owner}/{repo}/dependabot/runner-settings endpoint (Set repository Dependabot runner settings)

Sets the runner Dependabot uses for this repository.
This is the same setting
as on the repository's code security settings page.

'labeled' turns on labeled runners with exactly one runner label and an optional
runner group.
'standard' turns them off and clears the label and group.

Labeled runners are only available for private and internal repositories with
GitHub Actions enabled.
The response returns the settings after the change.

Repository administrators and users who can manage security products for the
repository can use this endpoint, subject to enterprise policy.
OAuth app tokens
and personal access tokens (classic) require the 'repo' scope.
GitHub App tokens
and fine-grained personal access tokens require repository Administration write
permission.
Workflow 'GITHUB_TOKEN' access is not supported.

Endpoint: PUT /repos/{owner}/{repo}/dependabot/runner-settings
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubDependabotRepositoryRunnerSettings -Owner 'octocat' -Repo 'Hello-World' -RunnerType 'standard' -Body @{ key = 'value' }
```

Invokes PUT /repos/{owner}/{repo}/dependabot/runner-settings

### EXAMPLE 2

```powershell
Set-GitHubDependabotRepositoryRunnerSettings -Owner 'octocat' -Repo 'Hello-World' -Body @{ runner_type = 'standard' }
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

### -RunnerGroup

Optional for 'labeled'.
Omitted, 'null' or blank means no group.
Not allowed for 'standard'.

Body property [ runner_group ]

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

### -RunnerLabels

Required for 'labeled'.
Exactly one non-blank runner label.
Not allowed for 'standard'.

Body property [ runner_labels ]

```yaml
Type: System.String[]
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

### -RunnerType

'labeled' for labeled runners, 'standard' for standard GitHub-hosted runners.

Required unless -Body is used

Body property [ runner_type ]

Allowed values:
'standard', 'labeled'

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

OperationId: dependabot/set-repository-runner-settings
Category: dependabot / runner-settings


## RELATED LINKS

- [](https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#set-repository-dependabot-runner-settings
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryRunnerSettings.html)
- [https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#set-repository-dependabot-runner-settings
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryRunnerSettings.html]()
{% endraw %}
