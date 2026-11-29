---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestMergeAsyncResult.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Get-GitHubPullRequestMergeAsyncResult
---
{% raw %}

# Get-GitHubPullRequestMergeAsyncResult

## SYNOPSIS

Get the result of an asynchronous merge

## SYNTAX

### __AllParameterSets

```
Get-GitHubPullRequestMergeAsyncResult [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 [-Uuid] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPullRequestMergeAsyncResult

## DESCRIPTION

The Get-GitHubPullRequestMergeAsyncResult cmdlet invokes the GET method of the /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid} endpoint (Get the result of an asynchronous merge)

Fetches the current result of an asynchronous merge request, identified by the UUID that was returned when the merge was requested.

While the request's status is 'pending', the response includes the UUID, merge method, merge action, and expected head SHA of the request.
Once the asynchronous request completes, its status is one of:

- 'merged': The pull request was merged into the base branch.
The response includes the merge commit OID.
- 'enqueued': The pull request was added to a merge queue.
- 'failed': The request failed.
The response includes a message describing the failure.

An 'enqueued' result is final for the merge queue requests and does not mean the pull request has merged.
This result does not change when the merge queue later merges the pull request.
To get the eventual merge status, check if a pull request has been merged (https://docs.github.com/rest/pulls/pulls#check-if-a-pull-request-has-been-merged).

The result of an asynchronous merge request is retained for 24 hours after its most recent update.
After this window the request expires and this endpoint returns a '404' response for its UUID.

Endpoint: GET /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}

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

### -Uuid

The UUID of the asynchronous merge request, as returned when the merge was requested.

Path parameter [ uuid ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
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

OperationId: pulls/get-merge-async-result
Category: pulls / pulls


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#get-the-result-of-an-asynchronous-merge
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestMergeAsyncResult.html)
- [https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#get-the-result-of-an-asynchronous-merge
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestMergeAsyncResult.html]()
{% endraw %}
