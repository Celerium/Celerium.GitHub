---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Reactions/New-GitHubReactionForPullRequestReviewComment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Reactions
PlatyPS schema version: 2024-05-01
title: New-GitHubReactionForPullRequestReviewComment
---
{% raw %}

# New-GitHubReactionForPullRequestReviewComment

## SYNOPSIS

Create reaction for a pull request review comment

## SYNTAX

### Default (Default)

```
New-GitHubReactionForPullRequestReviewComment [-Owner] <string> [-Repo] <string> [-CommentId] <long>
 -Content <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubReactionForPullRequestReviewComment [-Owner] <string> [-Repo] <string> [-CommentId] <long>
 -Body <Object> [-Content <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewReactionForPullRequestReviewComment

## DESCRIPTION

The New-GitHubReactionForPullRequestReviewComment cmdlet invokes the POST method of the /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions endpoint (Create reaction for a pull request review comment)

Create a reaction to a pull request review comment (https://docs.github.com/rest/pulls/comments#get-a-review-comment-for-a-pull-request).
A response with an HTTP '200' status means that you already added the reaction type to this pull request review comment.

Endpoint: POST /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubReactionForPullRequestReviewComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1 -Content '+1' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions

### EXAMPLE 2

```powershell
New-GitHubReactionForPullRequestReviewComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1 -Body @{ content = '+1' }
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

### -Content

The reaction type (https://docs.github.com/rest/reactions/reactions#about-reactions) to add to the pull request review comment.

Required unless -Body is used

Allowed values:
'+1', '-1', 'laugh', 'confused', 'heart', 'hooray', 'rocket', 'eyes'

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: reactions/create-for-pull-request-review-comment
Category: reactions / reactions


## RELATED LINKS

- [](https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-pull-request-review-comment
https://celerium.github.io/Celerium.GitHub/site/Reactions/New-GitHubReactionForPullRequestReviewComment.html)
- [https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-pull-request-review-comment
https://celerium.github.io/Celerium.GitHub/site/Reactions/New-GitHubReactionForPullRequestReviewComment.html]()
{% endraw %}
