---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryBranchesForHeadCommit.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Commits
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryBranchesForHeadCommit
---
{% raw %}

# Get-GitHubRepositoryBranchesForHeadCommit

## SYNOPSIS

List branches for HEAD commit

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryBranchesForHeadCommit [-Owner] <string> [-Repo] <string> [-CommitSha] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryBranchesForHeadCommit

## DESCRIPTION

The Get-GitHubRepositoryBranchesForHeadCommit cmdlet invokes the GET method of the /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head endpoint (List branches for HEAD commit)

Protected branches are available in public repositories with GitHub Free and GitHub Free for organizations, and in public and private repositories with GitHub Pro, GitHub Team, GitHub Enterprise Cloud, and GitHub Enterprise Server.
For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

Returns all branches where the given commit SHA is the HEAD, or latest commit for the branch.

Endpoint: GET /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head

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

### -CommitSha

The SHA of the commit.

Path parameter [ commit_sha ]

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/list-branches-for-head-commit
Category: commits / commits


## RELATED LINKS

- [](https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-branches-for-head-commit
https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryBranchesForHeadCommit.html)
- [https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-branches-for-head-commit
https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryBranchesForHeadCommit.html]()
{% endraw %}
