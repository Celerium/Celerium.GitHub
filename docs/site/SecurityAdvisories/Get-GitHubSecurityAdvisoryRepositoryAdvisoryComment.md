---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecurityAdvisories
PlatyPS schema version: 2024-05-01
title: Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment
---
{% raw %}

# Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment

## SYNOPSIS

Get a repository advisory comment

## SYNTAX

### __AllParameterSets

```
Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment [-Owner] <string> [-Repo] <string>
 [-GhsaId] <string> [-CommentId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSecurityAdvisoryRepositoryAdvisoryComment

## DESCRIPTION

The Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment cmdlet invokes the GET method of the /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id} endpoint (Get a repository advisory comment)

Get a comment on a repository security advisory using the comment's ID.

Advisory collaborators can view all non-confidential comments on advisories they have access to.
Other users can only view comments that are not considered internal.

GitHub Apps and fine-grained personal access tokens with the 'repository_advisories: read' permission can view all non-confidential comments, including internal comments.

OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:read' scope to get a comment on a security advisory in a private repository, or any unpublished security advisory that the authenticated user has access to.

Endpoint: GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -CommentId 1
```

Invokes GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}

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
  Position: 3
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GhsaId

The GHSA (GitHub Security Advisory) identifier of the advisory.

Path parameter [ ghsa_id ]

```yaml
Type: System.String
DefaultValue: ''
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

OperationId: security-advisories/get-repository-advisory-comment
Category: security-advisories / repository-advisories


## RELATED LINKS

- [](https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#get-a-repository-advisory-comment
https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment.html)
- [https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#get-a-repository-advisory-comment
https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment.html]()
{% endraw %}
