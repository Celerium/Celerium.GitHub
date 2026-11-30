---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Collaborators/Get-GitHubRepositoryCheckCollaborator.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Collaborators
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryCheckCollaborator
---
{% raw %}

# Get-GitHubRepositoryCheckCollaborator

## SYNOPSIS

Check if a user is a repository collaborator

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryCheckCollaborator [-Owner] <string> [-Repo] <string> [-Username] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryCheckCollaborator

## DESCRIPTION

The Get-GitHubRepositoryCheckCollaborator cmdlet invokes the GET method of the /repos/{owner}/{repo}/collaborators/{username} endpoint (Check if a user is a repository collaborator)

For organization-owned repositories, the list of collaborators includes outside collaborators, organization members that are direct collaborators, organization members with access through team memberships, organization members with access through default organization permissions, and organization owners.

Team members will include the members of child teams.

The authenticated user must have push access to the repository to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'read:org' and 'repo' scopes to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/collaborators/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryCheckCollaborator -Owner 'octocat' -Repo 'Hello-World' -Username 'octocat'
```

Invokes GET /repos/{owner}/{repo}/collaborators/{username}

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

### -Username

The handle for the GitHub user account.

Path parameter [ username ]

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

OperationId: repos/check-collaborator
Category: collaborators / collaborators
Boolean endpoint: returns $true for a 204 response & $false for a 404 response


## RELATED LINKS

- [](https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#check-if-a-user-is-a-repository-collaborator
https://celerium.github.io/Celerium.GitHub/site/Collaborators/Get-GitHubRepositoryCheckCollaborator.html)
- [https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#check-if-a-user-is-a-repository-collaborator
https://celerium.github.io/Celerium.GitHub/site/Collaborators/Get-GitHubRepositoryCheckCollaborator.html]()
{% endraw %}
