---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestCommentsForReview.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Get-GitHubPullRequestCommentsForReview
---
{% raw %}

# Get-GitHubPullRequestCommentsForReview

## SYNOPSIS

List comments for a pull request review

## SYNTAX

### __AllParameterSets

```
Get-GitHubPullRequestCommentsForReview [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 [-ReviewId] <long> [-PerPage <long>] [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPullRequestCommentsForReview

## DESCRIPTION

The Get-GitHubPullRequestCommentsForReview cmdlet invokes the GET method of the /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/comments endpoint (List comments for a pull request review)

Lists comments for a specific pull request review.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github-commitcomment.raw+json': Returns the raw markdown body.
Response will include 'body'.
This is the default if you do not pass any specific media type.
- 'application/vnd.github-commitcomment.text+json': Returns a text only representation of the markdown body.
Response will include 'body_text'.
- 'application/vnd.github-commitcomment.html+json': Returns HTML rendered from the body's markdown.
Response will include 'body_html'.
- 'application/vnd.github-commitcomment.full+json': Returns raw, text, and HTML representations.
Response will include 'body', 'body_text', and 'body_html'.

Endpoint: GET /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/comments
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubPullRequestCommentsForReview -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -ReviewId 1
```

Invokes GET /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/comments

### EXAMPLE 2

```powershell
Get-GitHubPullRequestCommentsForReview -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -ReviewId 1 -AllResults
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

### -ReviewId

The unique identifier of the review.

Path parameter [ review_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: pulls/list-comments-for-review
Category: pulls / reviews


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#list-comments-for-a-pull-request-review
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestCommentsForReview.html)
- [https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#list-comments-for-a-pull-request-review
https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestCommentsForReview.html]()
{% endraw %}
