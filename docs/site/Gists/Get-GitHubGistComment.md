---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistComment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Gists
PlatyPS schema version: 2024-05-01
title: Get-GitHubGistComment
---
{% raw %}

# Get-GitHubGistComment

## SYNOPSIS

Get a gist comment

## SYNTAX

### __AllParameterSets

```
Get-GitHubGistComment [-GistId] <string> [-CommentId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHGistComment

## DESCRIPTION

The Get-GitHubGistComment cmdlet invokes the GET method of the /gists/{gist_id}/comments/{comment_id} endpoint (Get a gist comment)

Gets a comment on a gist.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github.raw+json': Returns the raw markdown.
This is the default if you do not pass any specific media type.

Endpoint: GET /gists/{gist_id}/comments/{comment_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -CommentId 1
```

Invokes GET /gists/{gist_id}/comments/{comment_id}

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
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GistId

The unique identifier of the gist.

Path parameter [ gist_id ]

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

OperationId: gists/get-comment
Category: gists / comments
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#get-a-gist-comment
https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistComment.html)
- [https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#get-a-gist-comment
https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistComment.html]()
{% endraw %}
