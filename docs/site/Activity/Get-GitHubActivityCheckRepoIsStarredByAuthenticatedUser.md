---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser
---
{% raw %}

# Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser

## SYNOPSIS

Check if a repository is starred by the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser [-Owner] <string> [-Repo] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActivityCheckRepoIsStarredByAuthenticatedUser

## DESCRIPTION

The Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser cmdlet invokes the GET method of the /user/starred/{owner}/{repo} endpoint (Check if a repository is starred by the authenticated user)

Whether the authenticated user has starred the repository.

Endpoint: GET /user/starred/{owner}/{repo}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /user/starred/{owner}/{repo}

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

OperationId: activity/check-repo-is-starred-by-authenticated-user
Category: activity / starring
Not enabled for GitHub Apps
Boolean endpoint: returns $true for a 204 response & $false for a 404 response


## RELATED LINKS

- [](https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#check-if-a-repository-is-starred-by-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser.html)
- [https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#check-if-a-repository-is-starred-by-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser.html]()
{% endraw %}
