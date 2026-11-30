---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestStack.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Get-GitHubPullRequestStack
---
{% raw %}

# Get-GitHubPullRequestStack

## SYNOPSIS

Get a pull request stack

## SYNTAX

### __AllParameterSets

```
Get-GitHubPullRequestStack [-Owner] <string> [-Repo] <string> [-StackNumber] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPullRequestStack

## DESCRIPTION

The Get-GitHubPullRequestStack cmdlet invokes the GET method of the /repos/{owner}/{repo}/stacks/{stack_number} endpoint (Get a pull request stack)

Gets a pull request stack by providing its stack number.

Endpoint: GET /repos/{owner}/{repo}/stacks/{stack_number}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubPullRequestStack -Owner 'octocat' -Repo 'Hello-World' -StackNumber 1
```

Invokes GET /repos/{owner}/{repo}/stacks/{stack_number}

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

OperationId: pull-request-stacks/get
Category: pulls / stacks


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#get-a-pull-request-stack
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestStack.html)
- [https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#get-a-pull-request-stack
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestStack.html]()
{% endraw %}
