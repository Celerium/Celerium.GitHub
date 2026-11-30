---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamRepoInOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Remove-GitHubTeamRepoInOrg
---
{% raw %}

# Remove-GitHubTeamRepoInOrg

## SYNOPSIS

Remove a repository from a team

## SYNTAX

### __AllParameterSets

```
Remove-GitHubTeamRepoInOrg [-Org] <string> [-TeamSlug] <string> [-Owner] <string> [-Repo] <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveTeamRepoInOrg

## DESCRIPTION

The Remove-GitHubTeamRepoInOrg cmdlet invokes the DELETE method of the /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo} endpoint (Remove a repository from a team)

If the authenticated user is an organization owner or a team maintainer, they can remove any repositories from the team.
To remove a repository from a team as an organization member, the authenticated user must have admin access to the repository and must be able to see the team.
This does not delete the repository, it just removes it from the team.
[!NOTE]
You can also specify a team by 'org_id' and 'team_id' using the route 'DELETE /organizations/{org_id}/team/{team_id}/repos/{owner}/{repo}'.

Endpoint: DELETE /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubTeamRepoInOrg -Org 'github' -TeamSlug 'justice-league' -Owner 'octocat' -Repo 'Hello-World'
```

Invokes DELETE /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}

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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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
  Position: 2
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
  Position: 3
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TeamSlug

The slug of the team name.

Path parameter [ team_slug ]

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

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: teams/remove-repo-in-org
Category: teams / teams


## RELATED LINKS

- [](https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#remove-a-repository-from-a-team
https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamRepoInOrg.html)
- [https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#remove-a-repository-from-a-team
https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamRepoInOrg.html]()
{% endraw %}
