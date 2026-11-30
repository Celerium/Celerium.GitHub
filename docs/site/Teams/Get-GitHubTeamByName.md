---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamByName.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Get-GitHubTeamByName
---
{% raw %}

# Get-GitHubTeamByName

## SYNOPSIS

Get a team by name

## SYNTAX

### __AllParameterSets

```
Get-GitHubTeamByName [-Org] <string> [-TeamSlug] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHTeamByName

## DESCRIPTION

The Get-GitHubTeamByName cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug} endpoint (Get a team by name)

Gets a team using the team's 'slug'.
To create the 'slug', GitHub replaces special characters in the 'name' string, changes all words to lowercase, and replaces spaces with a '-' separator.
For example, '"My TEam N?me"' would become 'my-team-name'.
[!NOTE]
You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}'.

Endpoint: GET /orgs/{org}/teams/{team_slug}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubTeamByName -Org 'github' -TeamSlug 'justice-league'
```

Invokes GET /orgs/{org}/teams/{team_slug}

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

OperationId: teams/get-by-name
Category: teams / teams


## RELATED LINKS

- [](https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-by-name
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamByName.html)
- [https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-by-name
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamByName.html]()
{% endraw %}
