---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryPlanningStatuses.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryPlanningStatuses
---
{% raw %}

# Get-GitHubRepositoryPlanningStatuses

## SYNOPSIS

List planning statuses for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryPlanningStatuses [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryPlanningStatuses

## DESCRIPTION

The Get-GitHubRepositoryPlanningStatuses cmdlet invokes the GET method of the /repos/{owner}/{repo}/planning-statuses endpoint (List planning statuses for a repository)

Lists the selectable planning statuses available.
Planning statuses are returned in deterministic display order:
Backlog, Todo, In progress, In review, Done, Not planned, and Duplicate.
Clients should expect new keys to be added.
Returns '404 Not Found' when issue statuses aren't available in the repository.
[!NOTE]
Issue statuses are in preview and subject to change.
They're only available to accounts enrolled in the preview.

You need read access to the repository's issues to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope
to use this endpoint with a private repository.

Fine-grained access tokens require the "Issues" repository permission (read).

Endpoint: GET /repos/{owner}/{repo}/planning-statuses
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryPlanningStatuses -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/planning-statuses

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

OperationId: repos/list-planning-statuses
Category: repos / planning-statuses


## RELATED LINKS

- [](https://docs.github.com/rest/repos/planning-statuses?apiVersion=2026-03-10#list-planning-statuses-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryPlanningStatuses.html)
- [https://docs.github.com/rest/repos/planning-statuses?apiVersion=2026-03-10#list-planning-statuses-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryPlanningStatuses.html]()
{% endraw %}
