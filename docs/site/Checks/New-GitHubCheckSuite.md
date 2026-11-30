---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheckSuite.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Checks
PlatyPS schema version: 2024-05-01
title: New-GitHubCheckSuite
---
{% raw %}

# New-GitHubCheckSuite

## SYNOPSIS

Create a check suite

## SYNTAX

### Default (Default)

```
New-GitHubCheckSuite [-Owner] <string> [-Repo] <string> -HeadSha <string> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubCheckSuite [-Owner] <string> [-Repo] <string> -Body <Object> [-HeadSha <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCheckSuite

## DESCRIPTION

The New-GitHubCheckSuite cmdlet invokes the POST method of the /repos/{owner}/{repo}/check-suites endpoint (Create a check suite)

Creates a check suite manually.
By default, check suites are automatically created when you create a check run (https://docs.github.com/rest/checks/runs).
You only need to use this endpoint for manually creating check suites when you've disabled automatic creation using "Update repository preferences for check suites (https://docs.github.com/rest/checks/suites#update-repository-preferences-for-check-suites)".
[!NOTE]
The Checks API only looks for pushes in the repository where the check suite or check run were created.
Pushes to a branch in a forked repository are not detected and return an empty 'pull_requests' array and a 'null' value for 'head_branch'.

OAuth apps and personal access tokens (classic) cannot use this endpoint.

Endpoint: POST /repos/{owner}/{repo}/check-suites
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCheckSuite -Owner 'octocat' -Repo 'Hello-World' -HeadSha 'd6fde92930d4715a2b49857d24b940956b26d2d3' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/check-suites

### EXAMPLE 2

```powershell
New-GitHubCheckSuite -Owner 'octocat' -Repo 'Hello-World' -Body @{ head_sha = 'd6fde92930d4715a2b49857d24b940956b26d2d3' }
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

### -HeadSha

The sha of the head commit.

Required unless -Body is used

Body property [ head_sha ]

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

OperationId: checks/create-suite
Category: checks / suites


## RELATED LINKS

- [](https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#create-a-check-suite
https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheckSuite.html)
- [https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#create-a-check-suite
https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheckSuite.html]()
{% endraw %}
