---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Checks/Get-GitHubCheckSuite.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Checks
PlatyPS schema version: 2024-05-01
title: Get-GitHubCheckSuite
---
{% raw %}

# Get-GitHubCheckSuite

## SYNOPSIS

Get a check suite

## SYNTAX

### __AllParameterSets

```
Get-GitHubCheckSuite [-Owner] <string> [-Repo] <string> [-CheckSuiteId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCheckSuite

## DESCRIPTION

The Get-GitHubCheckSuite cmdlet invokes the GET method of the /repos/{owner}/{repo}/check-suites/{check_suite_id} endpoint (Get a check suite)

Gets a single check suite using its 'id'.
[!NOTE]
The Checks API only looks for pushes in the repository where the check suite or check run were created.
Pushes to a branch in a forked repository are not detected and return an empty 'pull_requests' array and a 'null' value for 'head_branch'.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint on a private repository.

Endpoint: GET /repos/{owner}/{repo}/check-suites/{check_suite_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCheckSuite -Owner 'octocat' -Repo 'Hello-World' -CheckSuiteId 1
```

Invokes GET /repos/{owner}/{repo}/check-suites/{check_suite_id}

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

### -CheckSuiteId

The unique identifier of the check suite.

Path parameter [ check_suite_id ]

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

OperationId: checks/get-suite
Category: checks / suites


## RELATED LINKS

- [](https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#get-a-check-suite
https://celerium.github.io/Celerium.GitHub/site/Checks/Get-GitHubCheckSuite.html)
- [https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#get-a-check-suite
https://celerium.github.io/Celerium.GitHub/site/Checks/Get-GitHubCheckSuite.html]()
{% endraw %}
