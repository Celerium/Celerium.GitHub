---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueLabel.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: New-GitHubIssueLabel
---
{% raw %}

# New-GitHubIssueLabel

## SYNOPSIS

Create a label

## SYNTAX

### Default (Default)

```
New-GitHubIssueLabel [-Owner] <string> [-Repo] <string> -Name <string> [-Color <string>]
 [-Description <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubIssueLabel [-Owner] <string> [-Repo] <string> -Body <Object> [-Name <string>]
 [-Color <string>] [-Description <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewIssueLabel

## DESCRIPTION

The New-GitHubIssueLabel cmdlet invokes the POST method of the /repos/{owner}/{repo}/labels endpoint (Create a label)

Creates a label for the specified repository with the given name and color.
The name and color parameters are required.
The color must be a valid hexadecimal color code (http://www.color-hex.com/).

Endpoint: POST /repos/{owner}/{repo}/labels
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubIssueLabel -Owner 'octocat' -Repo 'Hello-World' -Name 'bug' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/labels

### EXAMPLE 2

```powershell
New-GitHubIssueLabel -Owner 'octocat' -Repo 'Hello-World' -Body @{ name = 'bug' }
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

### -Color

The hexadecimal color code (http://www.color-hex.com/) for the label, without the leading '#'.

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

### -Description

A short description of the label.
Must be 100 characters or fewer.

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

### -Name

The name of the label.
Emoji can be added to label names, using either native emoji or colon-style markup.
For example, typing ':strawberry:' will render the emoji :strawberry: (https://github.githubassets.com/images/icons/emoji/unicode/1f353.png).
For a full list of available emoji and codes, see "Emoji cheat sheet (https://github.com/ikatyang/emoji-cheat-sheet)."

Required unless -Body is used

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: issues/create-label
Category: issues / labels


## RELATED LINKS

- [](https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#create-a-label
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueLabel.html)
- [https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#create-a-label
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueLabel.html]()
{% endraw %}
