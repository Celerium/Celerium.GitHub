---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamCheckPermissionsForRepoInOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Get-GitHubTeamCheckPermissionsForRepoInOrg
---
{% raw %}

# Get-GitHubTeamCheckPermissionsForRepoInOrg

## SYNOPSIS

Check team permissions for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubTeamCheckPermissionsForRepoInOrg [-Org] <string> [-TeamSlug] <string> [-Owner] <string>
 [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHTeamCheckPermissionsForRepoInOrg

## DESCRIPTION

The Get-GitHubTeamCheckPermissionsForRepoInOrg cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo} endpoint (Check team permissions for a repository)

Checks whether a team has 'admin', 'push', 'maintain', 'triage', or 'pull' permission for a repository.
Repositories inherited through a parent team will also be checked.

You can also get information about the specified repository, including what permissions the team grants on it, by passing the following custom media type (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types/) via the 'application/vnd.github.v3.repository+json' accept header.

If a team doesn't have permission for the repository, you will receive a '404 Not Found' response status.

If the repository is private, you must have at least 'read' permission for that repository, and your token must have the 'repo' or 'admin:org' scope.
Otherwise, you will receive a '404 Not Found' response status.
[!NOTE]
You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}/repos/{owner}/{repo}'.

Endpoint: GET /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubTeamCheckPermissionsForRepoInOrg -Org 'github' -TeamSlug 'justice-league' -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}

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

OperationId: teams/check-permissions-for-repo-in-org
Category: teams / teams


## RELATED LINKS

- [](https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#check-team-permissions-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamCheckPermissionsForRepoInOrg.html)
- [https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#check-team-permissions-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamCheckPermissionsForRepoInOrg.html]()
{% endraw %}
