---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembersInOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Get-GitHubTeamMembersInOrg
---
{% raw %}

# Get-GitHubTeamMembersInOrg

## SYNOPSIS

List team members

## SYNTAX

### __AllParameterSets

```
Get-GitHubTeamMembersInOrg [-Org] <string> [-TeamSlug] <string> [-Role <string>] [-PerPage <long>]
 [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHTeamMembersInOrg

## DESCRIPTION

The Get-GitHubTeamMembersInOrg cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug}/members endpoint (List team members)

Team members will include the members of child teams.

Each member includes their 'role' on the team ('member' or 'maintainer') and an 'inherited' flag indicating whether the membership is inherited from a child team ('true') or is a direct membership ('false').
These fields let you read a member's role and direct/inherited status without additional requests.

To list members in a team, the team must be visible to the authenticated user.
[!NOTE]
You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}/members'.

Endpoint: GET /orgs/{org}/teams/{team_slug}/members
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubTeamMembersInOrg -Org 'github' -TeamSlug 'justice-league'
```

Invokes GET /orgs/{org}/teams/{team_slug}/members

### EXAMPLE 2

```powershell
Get-GitHubTeamMembersInOrg -Org 'github' -TeamSlug 'justice-league' -AllResults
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

### -Role

Filters members returned by their role in the team.

Query parameter [ role ]

Default value: all

Allowed values:
'member', 'maintainer', 'all'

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

OperationId: teams/list-members-in-org
Category: teams / members


## RELATED LINKS

- [](https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-team-members
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembersInOrg.html)
- [https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-team-members
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembersInOrg.html]()
{% endraw %}
