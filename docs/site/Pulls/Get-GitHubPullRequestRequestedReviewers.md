---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestRequestedReviewers.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Get-GitHubPullRequestRequestedReviewers
---
{% raw %}

# Get-GitHubPullRequestRequestedReviewers

## SYNOPSIS

Get all requested reviewers for a pull request

## SYNTAX

### __AllParameterSets

```
Get-GitHubPullRequestRequestedReviewers [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPullRequestRequestedReviewers

## DESCRIPTION

The Get-GitHubPullRequestRequestedReviewers cmdlet invokes the GET method of the /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers endpoint (Get all requested reviewers for a pull request)

Gets the users or teams whose review is requested for a pull request.
Once a requested reviewer submits a review, they are no longer considered a requested reviewer.
Their review will instead be returned by the List reviews for a pull request (https://docs.github.com/rest/pulls/reviews#list-reviews-for-a-pull-request) operation.

Endpoint: GET /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubPullRequestRequestedReviewers -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1
```

Invokes GET /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers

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

OperationId: pulls/list-requested-reviewers
Category: pulls / review-requests


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#get-all-requested-reviewers-for-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestRequestedReviewers.html)
- [https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#get-all-requested-reviewers-for-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestRequestedReviewers.html]()
{% endraw %}
