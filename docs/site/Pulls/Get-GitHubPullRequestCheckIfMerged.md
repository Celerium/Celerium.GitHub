---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestCheckIfMerged.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Get-GitHubPullRequestCheckIfMerged
---
{% raw %}

# Get-GitHubPullRequestCheckIfMerged

## SYNOPSIS

Check if a pull request has been merged

## SYNTAX

### __AllParameterSets

```
Get-GitHubPullRequestCheckIfMerged [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPullRequestCheckIfMerged

## DESCRIPTION

The Get-GitHubPullRequestCheckIfMerged cmdlet invokes the GET method of the /repos/{owner}/{repo}/pulls/{pull_number}/merge endpoint (Check if a pull request has been merged)

Checks if a pull request has been merged into the base branch.
The HTTP status of the response indicates whether or not the pull request has been merged; the response body is empty.

Endpoint: GET /repos/{owner}/{repo}/pulls/{pull_number}/merge
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubPullRequestCheckIfMerged -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1
```

Invokes GET /repos/{owner}/{repo}/pulls/{pull_number}/merge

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

OperationId: pulls/check-if-merged
Category: pulls / pulls
Boolean endpoint: returns $true for a 204 response & $false for a 404 response


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#check-if-a-pull-request-has-been-merged
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestCheckIfMerged.html)
- [https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#check-if-a-pull-request-has-been-merged
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestCheckIfMerged.html]()
{% endraw %}
