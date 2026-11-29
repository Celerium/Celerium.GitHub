---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Remove-GitHubAgentMergeEnrollment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Remove-GitHubAgentMergeEnrollment
---
{% raw %}

# Remove-GitHubAgentMergeEnrollment

## SYNOPSIS

Disable Agent Merge for a pull request

## SYNTAX

### __AllParameterSets

```
Remove-GitHubAgentMergeEnrollment [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveAgentMergeEnrollment

## DESCRIPTION

The Remove-GitHubAgentMergeEnrollment cmdlet invokes the DELETE method of the /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge endpoint (Disable Agent Merge for a pull request)

Disables Agent Merge for a pull request.

You must have write access to the repository.
Disabling does not require
enrollment eligibility: your Copilot subscription, coding-agent and Automations
policies, the Agent Merge execution flag, pull request state, stack membership,
and repository archive state do not prevent cleanup.
Authentication, token
repository selection, and "Agent tasks" write permission remain required.

OAuth app tokens and personal access tokens (classic) need the repo scope for private or internal repositories, or the public_repo scope for public repositories.

Endpoint: DELETE /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubAgentMergeEnrollment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 42
```

Invokes DELETE /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge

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

OperationId: agent-merge/delete-agent-merge-enrollment
Category: pulls / agent-merge


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#disable-agent-merge-for-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Pulls/Remove-GitHubAgentMergeEnrollment.html)
- [https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#disable-agent-merge-for-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Pulls/Remove-GitHubAgentMergeEnrollment.html]()
{% endraw %}
