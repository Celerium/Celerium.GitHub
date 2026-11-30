---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationRepoAutomations.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: AgentAutomations
PlatyPS schema version: 2024-05-01
title: Get-GitHubAgentAutomationRepoAutomations
---
{% raw %}

# Get-GitHubAgentAutomationRepoAutomations

## SYNOPSIS

List automations for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubAgentAutomationRepoAutomations [-Owner] <string> [-Repo] <string> [-Page <long>]
 [-PerPage <long>] [-Type <string>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAgentAutomationRepoAutomations

## DESCRIPTION

The Get-GitHubAgentAutomationRepoAutomations cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/automations endpoint (List automations for a repository)

[!NOTE]
This endpoint is in public preview and is subject to change.

Returns a paginated list of automations for a repository, including shared
automations and personal automations created by the caller.
'total_count' is the number of caller-visible automations matching the supplied
filters across all pages.
Use the 'type' field to distinguish personal and shared
automations.

GitHub App installation access tokens can list shared automations.
The installation must belong to the repository owner and the token must have
"Agent tasks" repository permissions (read).
Personal automations require a user token.

To call this endpoint, OAuth app tokens and personal access tokens (classic)
need the 'repo' scope.

Fine-grained access tokens for "List automations for a repository"

This endpoint works with the following fine-grained token types:

- GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
- GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
- Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

The fine-grained token must have the following permission set:

- "Agent tasks" repository permissions (read)

Endpoint: GET /agents/repos/{owner}/{repo}/automations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAgentAutomationRepoAutomations -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /agents/repos/{owner}/{repo}/automations

### EXAMPLE 2

```powershell
Get-GitHubAgentAutomationRepoAutomations -Owner 'octocat' -Repo 'Hello-World' -AllResults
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

The name of the repository.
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

### -Type

Filter automations by type.
'personal' returns automations owned by their creator, 'shared' returns automations owned by the repository.
Omit to return both.

Query parameter [ type ]

Allowed values:
'personal', 'shared'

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

OperationId: agent-automations/list-repo-automations
Category: agent-automations / agent-automations


## RELATED LINKS

- [](https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automations-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationRepoAutomations.html)
- [https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automations-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationRepoAutomations.html]()
{% endraw %}
