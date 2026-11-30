---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddOrUpdateMembershipForUserInOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Set-GitHubTeamAddOrUpdateMembershipForUserInOrg
---
{% raw %}

# Set-GitHubTeamAddOrUpdateMembershipForUserInOrg

## SYNOPSIS

Add or update team membership for a user

## SYNTAX

### __AllParameterSets

```
Set-GitHubTeamAddOrUpdateMembershipForUserInOrg [-Org] <string> [-TeamSlug] <string>
 [-Username] <string> [-Role <string>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetTeamAddOrUpdateMembershipForUserInOrg

## DESCRIPTION

The Set-GitHubTeamAddOrUpdateMembershipForUserInOrg cmdlet invokes the PUT method of the /orgs/{org}/teams/{team_slug}/memberships/{username} endpoint (Add or update team membership for a user)

Adds an organization member to a team.
An authenticated organization owner or team maintainer can add organization members to a team.

Team synchronization is available for organizations using GitHub Enterprise Cloud.
For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.
[!NOTE]
When you have team synchronization set up for a team with your organization's identity provider (IdP), you will see an error if you attempt to use the API for making changes to the team's membership.
If you have access to manage group membership in your IdP, you can manage GitHub team membership through your identity provider, which automatically adds and removes team members in an organization.
For more information, see "Synchronizing teams between your identity provider and GitHub (https://docs.github.com/articles/synchronizing-teams-between-your-identity-provider-and-github/)."

An organization owner can add someone who is not part of the team's organization to a team.
When an organization owner adds someone to a team who is not an organization member, this endpoint will send an invitation to the person via email.
This newly-created membership will be in the "pending" state until the person accepts the invitation, at which point the membership will transition to the "active" state and the user will be added as a member of the team.

If the user is already a member of the team, this endpoint will update the role of the team member's role.
To update the membership of a team member, the authenticated user must be an organization owner or a team maintainer.
[!NOTE]
You can also specify a team by 'org_id' and 'team_id' using the route 'PUT /organizations/{org_id}/team/{team_id}/memberships/{username}'.

Endpoint: PUT /orgs/{org}/teams/{team_slug}/memberships/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubTeamAddOrUpdateMembershipForUserInOrg -Org 'github' -TeamSlug 'justice-league' -Username 'octocat'
```

Invokes PUT /orgs/{org}/teams/{team_slug}/memberships/{username}

### EXAMPLE 2

```powershell
Set-GitHubTeamAddOrUpdateMembershipForUserInOrg -Org 'github' -TeamSlug 'justice-league' -Username 'octocat' -Body @{ role = 'member' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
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

### -Role

The role that this user should have in the team.

Default value: member

Allowed values:
'member', 'maintainer'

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

OperationId: teams/add-or-update-membership-for-user-in-org
Category: teams / members


## RELATED LINKS

- [](https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-or-update-team-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddOrUpdateMembershipForUserInOrg.html)
- [https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-or-update-team-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddOrUpdateMembershipForUserInOrg.html]()
{% endraw %}
