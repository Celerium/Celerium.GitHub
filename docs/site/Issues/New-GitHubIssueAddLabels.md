---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueAddLabels.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: New-GitHubIssueAddLabels
---
{% raw %}

# New-GitHubIssueAddLabels

## SYNOPSIS

Add labels to an issue

## SYNTAX

### __AllParameterSets

```
New-GitHubIssueAddLabels [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 [-Labels <Object[]>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewIssueAddLabels

## DESCRIPTION

The New-GitHubIssueAddLabels cmdlet invokes the POST method of the /repos/{owner}/{repo}/issues/{issue_number}/labels endpoint (Add labels to an issue)

Adds labels to an issue.

Endpoint: POST /repos/{owner}/{repo}/issues/{issue_number}/labels
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubIssueAddLabels -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1
```

Invokes POST /repos/{owner}/{repo}/issues/{issue_number}/labels

### EXAMPLE 2

```powershell
New-GitHubIssueAddLabels -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ labels = @(@{ key = 'value' }) }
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

### -IssueNumber

The number that identifies the issue.

Path parameter [ issue_number ]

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

### -Labels

The labels to add to the issue's existing labels.
You can also pass an 'array' of labels directly, but GitHub recommends passing an object with the 'labels' key.
To replace all of the labels for an issue, use "Set labels for an issue (https://docs.github.com/rest/issues/labels#set-labels-for-an-issue)."

```yaml
Type: System.Object[]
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

OperationId: issues/add-labels
Category: issues / labels


## RELATED LINKS

- [](https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#add-labels-to-an-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueAddLabels.html)
- [https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#add-labels-to-an-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueAddLabels.html]()
{% endraw %}
