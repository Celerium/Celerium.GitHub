---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Reactions/Remove-GitHubReactionForPullRequestComment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Reactions
PlatyPS schema version: 2024-05-01
title: Remove-GitHubReactionForPullRequestComment
---
{% raw %}

# Remove-GitHubReactionForPullRequestComment

## SYNOPSIS

Delete a pull request comment reaction

## SYNTAX

### __AllParameterSets

```
Remove-GitHubReactionForPullRequestComment [-Owner] <string> [-Repo] <string> [-CommentId] <long>
 [-ReactionId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveReactionForPullRequestComment

## DESCRIPTION

The Remove-GitHubReactionForPullRequestComment cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions/{reaction_id} endpoint (Delete a pull request comment reaction)

[!NOTE]
You can also specify a repository by 'repository_id' using the route 'DELETE /repositories/:repository_id/pulls/comments/:comment_id/reactions/:reaction_id.'

Delete a reaction to a pull request review comment (https://docs.github.com/rest/pulls/comments#get-a-review-comment-for-a-pull-request).

Endpoint: DELETE /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions/{reaction_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubReactionForPullRequestComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1 -ReactionId 1
```

Invokes DELETE /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions/{reaction_id}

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

### -ReactionId

The unique identifier of the reaction.

Path parameter [ reaction_id ]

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

OperationId: reactions/delete-for-pull-request-comment
Category: reactions / reactions


## RELATED LINKS

- [](https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-pull-request-comment-reaction
https://celerium.github.io/Celerium.GitHub/site/Reactions/Remove-GitHubReactionForPullRequestComment.html)
- [https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-pull-request-comment-reaction
https://celerium.github.io/Celerium.GitHub/site/Reactions/Remove-GitHubReactionForPullRequestComment.html]()
{% endraw %}
