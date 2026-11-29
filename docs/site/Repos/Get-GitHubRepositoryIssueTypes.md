---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryIssueTypes.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryIssueTypes
---
{% raw %}

# Get-GitHubRepositoryIssueTypes

## SYNOPSIS

List issue types for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryIssueTypes [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryIssueTypes

## DESCRIPTION

The Get-GitHubRepositoryIssueTypes cmdlet invokes the GET method of the /repos/{owner}/{repo}/issue-types endpoint (List issue types for a repository)

Lists enabled issue types inherited from the repository owner.
OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.
Fine-grained access tokens require the "Metadata" repository permission (read).

Endpoint: GET /repos/{owner}/{repo}/issue-types
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryIssueTypes -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/issue-types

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/list-issue-types
Category: repos / issue-types


## RELATED LINKS

- [](https://docs.github.com/rest/repos/issue-types?apiVersion=2026-03-10#list-issue-types-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryIssueTypes.html)
- [https://docs.github.com/rest/repos/issue-types?apiVersion=2026-03-10#list-issue-types-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryIssueTypes.html]()
{% endraw %}
