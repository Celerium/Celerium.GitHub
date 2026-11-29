---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser
---
{% raw %}

# Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser

## SYNOPSIS

List devcontainer configurations in a repository for the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser [-Owner] <string> [-Repo] <string>
 [-PerPage <long>] [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodespaceDevcontainersInRepositoryForAuthenticatedUser

## DESCRIPTION

The Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser cmdlet invokes the GET method of the /repos/{owner}/{repo}/codespaces/devcontainers endpoint (List devcontainer configurations in a repository for the authenticated user)

Lists the devcontainer.json files associated with a specified repository and the authenticated user.
These files
specify launchpoint configurations for codespaces created within the repository.

OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/codespaces/devcontainers
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/codespaces/devcontainers

### EXAMPLE 2

```powershell
Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World' -AllResults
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

OperationId: codespaces/list-devcontainers-in-repository-for-authenticated-user
Category: codespaces / codespaces


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-devcontainer-configurations-in-a-repository-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser.html)
- [https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-devcontainer-configurations-in-a-repository-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser.html]()
{% endraw %}
