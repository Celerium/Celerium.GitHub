---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubAgentMergePutAgentMergeEnrollment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Set-GitHubAgentMergePutAgentMergeEnrollment
---
{% raw %}

# Set-GitHubAgentMergePutAgentMergeEnrollment

## SYNOPSIS

Update Agent Merge configuration for a pull request

## SYNTAX

### Default (Default)

```
Set-GitHubAgentMergePutAgentMergeEnrollment [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 -AllowedActions <string[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubAgentMergePutAgentMergeEnrollment [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 -Body <Object> [-AllowedActions <string[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetAgentMergePutAgentMergeEnrollment

## DESCRIPTION

The Set-GitHubAgentMergePutAgentMergeEnrollment cmdlet invokes the PUT method of the /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge endpoint (Update Agent Merge configuration for a pull request)

Updates the Agent Merge configuration for a pull request, enabling Agent Merge
or changing the allowed actions that Copilot is allowed to take on the pull
request.

If Agent Merge is currently enabled for the pull request, only the user
who most recently enabled it may change its allowed actions.

If enrollment eligibility cannot be determined, the operation returns '503'.

This endpoint is only available to users with a Copilot subscription,
excluding Copilot Free users.
You must have write access to the repository,
the pull request must not be from a fork or part of a stack, and the repository
must have the "Allow automations" setting enabled.

OAuth app tokens and personal access tokens (classic) need the repo scope for private or internal repositories, or the public_repo scope for public repositories.

Endpoint: PUT /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubAgentMergePutAgentMergeEnrollment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 42 -AllowedActions 'fix_ci' -Body @{ key = 'value' }
```

Invokes PUT /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge

### EXAMPLE 2

```powershell
Set-GitHubAgentMergePutAgentMergeEnrollment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 42 -Body @{ allowed_actions = 'fix_ci' }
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

### -AllowedActions

The set of actions that Copilot may perform on the pull request.

Required unless -Body is used

Body property [ allowed_actions ]

Allowed values:
'fix_ci', 'resolve_merge_conflicts'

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values
The Agent Merge enrollment configuration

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

### -PullNumber

The number that identifies the pull request.

Path parameter [ pull_number ]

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: agent-merge/put-agent-merge-enrollment
Category: pulls / agent-merge


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#update-agent-merge-configuration-for-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubAgentMergePutAgentMergeEnrollment.html)
- [https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#update-agent-merge-configuration-for-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubAgentMergePutAgentMergeEnrollment.html]()
{% endraw %}
