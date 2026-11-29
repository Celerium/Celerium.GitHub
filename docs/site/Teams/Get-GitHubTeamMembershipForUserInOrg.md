---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembershipForUserInOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Get-GitHubTeamMembershipForUserInOrg
---
{% raw %}

# Get-GitHubTeamMembershipForUserInOrg

## SYNOPSIS

Get team membership for a user

## SYNTAX

### __AllParameterSets

```
Get-GitHubTeamMembershipForUserInOrg [-Org] <string> [-TeamSlug] <string> [-Username] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHTeamMembershipForUserInOrg

## DESCRIPTION

The Get-GitHubTeamMembershipForUserInOrg cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug}/memberships/{username} endpoint (Get team membership for a user)

Team members will include the members of child teams.

To get a user's membership with a team, the team must be visible to the authenticated user.
[!NOTE]
You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}/memberships/{username}'.
[!NOTE]
The response contains the 'state' of the membership and the member's 'role'.

The 'role' for organization owners is set to 'maintainer'.
For more information about 'maintainer' roles, see Create a team (https://docs.github.com/rest/teams/teams#create-a-team).

Endpoint: GET /orgs/{org}/teams/{team_slug}/memberships/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubTeamMembershipForUserInOrg -Org 'github' -TeamSlug 'justice-league' -Username 'octocat'
```

Invokes GET /orgs/{org}/teams/{team_slug}/memberships/{username}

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

OperationId: teams/get-membership-for-user-in-org
Category: teams / members


## RELATED LINKS

- [](https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembershipForUserInOrg.html)
- [https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembershipForUserInOrg.html]()
{% endraw %}
