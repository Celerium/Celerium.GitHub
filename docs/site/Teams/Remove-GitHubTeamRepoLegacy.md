---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamRepoLegacy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Remove-GitHubTeamRepoLegacy
---
{% raw %}

# Remove-GitHubTeamRepoLegacy

## SYNOPSIS

Remove a repository from a team (Legacy)

## SYNTAX

### __AllParameterSets

```
Remove-GitHubTeamRepoLegacy [-TeamId] <long> [-Owner] <string> [-Repo] <string> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveTeamRepoLegacy

## DESCRIPTION

The Remove-GitHubTeamRepoLegacy cmdlet invokes the DELETE method of the /teams/{team_id}/repos/{owner}/{repo} endpoint (Remove a repository from a team (Legacy))

[!WARNING]
Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API.
We recommend migrating your existing code to use the new Remove a repository from a team (https://docs.github.com/rest/teams/teams#remove-a-repository-from-a-team) endpoint.

If the authenticated user is an organization owner or a team maintainer, they can remove any repositories from the team.
To remove a repository from a team as an organization member, the authenticated user must have admin access to the repository and must be able to see the team.
NOTE: This does not delete the repository, it just removes it from the team.

Endpoint: DELETE /teams/{team_id}/repos/{owner}/{repo}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubTeamRepoLegacy -TeamId 1 -Owner 'octocat' -Repo 'Hello-World'
```

Invokes DELETE /teams/{team_id}/repos/{owner}/{repo}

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
  Position: 1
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
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TeamId

The unique identifier of the team.

Path parameter [ team_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: teams/remove-repo-legacy
Category: teams / teams
Deprecated: this endpoint is deprecated by GitHub


## RELATED LINKS

- [](https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#remove-a-repository-from-a-team-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamRepoLegacy.html)
- [https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#remove-a-repository-from-a-team-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamRepoLegacy.html]()
{% endraw %}
