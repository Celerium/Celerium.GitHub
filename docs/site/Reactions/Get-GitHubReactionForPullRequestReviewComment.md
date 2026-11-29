---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Reactions/Get-GitHubReactionForPullRequestReviewComment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Reactions
PlatyPS schema version: 2024-05-01
title: Get-GitHubReactionForPullRequestReviewComment
---
{% raw %}

# Get-GitHubReactionForPullRequestReviewComment

## SYNOPSIS

List reactions for a pull request review comment

## SYNTAX

### __AllParameterSets

```
Get-GitHubReactionForPullRequestReviewComment [-Owner] <string> [-Repo] <string> [-CommentId] <long>
 [-Content <string>] [-PerPage <long>] [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHReactionForPullRequestReviewComment

## DESCRIPTION

The Get-GitHubReactionForPullRequestReviewComment cmdlet invokes the GET method of the /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions endpoint (List reactions for a pull request review comment)

List the reactions to a pull request review comment (https://docs.github.com/rest/pulls/comments#get-a-review-comment-for-a-pull-request).

Endpoint: GET /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubReactionForPullRequestReviewComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1
```

Invokes GET /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions

### EXAMPLE 2

```powershell
Get-GitHubReactionForPullRequestReviewComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1 -AllResults
```

Returns the items of every page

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

### -AllResults

Follows the pagination links & returns the items of every page.
100 items are requested per page unless the per page parameter is used

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -CommentId

The unique identifier of the comment.

Path parameter [ comment_id ]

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

### -Content

Returns a single reaction type (https://docs.github.com/rest/reactions/reactions#about-reactions).
Omit this parameter to list all reactions to a pull request review comment.

Query parameter [ content ]

Allowed values:
'+1', '-1', 'laugh', 'confused', 'heart', 'hooray', 'rocket', 'eyes'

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

### -Page

The page number of the results to fetch.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ page ]

Default value: 1

```yaml
Type: System.Int64
DefaultValue: 0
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

### -PerPage

The number of results per page (max 100).
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ per_page ]

Default value: 30

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: reactions/list-for-pull-request-review-comment
Category: reactions / reactions


## RELATED LINKS

- [](https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-a-pull-request-review-comment
https://celerium.github.io/Celerium.GitHub/site/Reactions/Get-GitHubReactionForPullRequestReviewComment.html)
- [https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-a-pull-request-review-comment
https://celerium.github.io/Celerium.GitHub/site/Reactions/Get-GitHubReactionForPullRequestReviewComment.html]()
{% endraw %}
