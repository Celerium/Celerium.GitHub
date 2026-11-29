---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/New-GitHubPullRequestStackUnstack.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: New-GitHubPullRequestStackUnstack
---
{% raw %}

# New-GitHubPullRequestStackUnstack

## SYNOPSIS

Remove pull requests from a pull request stack

## SYNTAX

### __AllParameterSets

```
New-GitHubPullRequestStackUnstack [-Owner] <string> [-Repo] <string> [-StackNumber] <long>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewPullRequestStackUnstack

## DESCRIPTION

The New-GitHubPullRequestStackUnstack cmdlet invokes the POST method of the /repos/{owner}/{repo}/stacks/{stack_number}/unstack endpoint (Remove pull requests from a pull request stack)

Removes the unmerged pull requests from a stack.
Pull requests that cannot be
unstacked (for example, those that are queued for merge) are left in place.
When pull requests remain in the stack, the updated
stack is returned with a '200'.
When no pull requests remain, the stack is
dissolved and a '204' is returned.

Endpoint: POST /repos/{owner}/{repo}/stacks/{stack_number}/unstack
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubPullRequestStackUnstack -Owner 'octocat' -Repo 'Hello-World' -StackNumber 1
```

Invokes POST /repos/{owner}/{repo}/stacks/{stack_number}/unstack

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

### -StackNumber

The number that identifies the pull request stack.

Path parameter [ stack_number ]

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

OperationId: pull-request-stacks/unstack
Category: pulls / stacks


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#remove-pull-requests-from-a-pull-request-stack
https://celerium.github.io/Celerium.GitHub/site/Pulls/New-GitHubPullRequestStackUnstack.html)
- [https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#remove-pull-requests-from-a-pull-request-stack
https://celerium.github.io/Celerium.GitHub/site/Pulls/New-GitHubPullRequestStackUnstack.html]()
{% endraw %}
