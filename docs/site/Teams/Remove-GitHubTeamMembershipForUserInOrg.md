---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamMembershipForUserInOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Remove-GitHubTeamMembershipForUserInOrg
---
{% raw %}

# Remove-GitHubTeamMembershipForUserInOrg

## SYNOPSIS

Remove team membership for a user

## SYNTAX

### __AllParameterSets

```
Remove-GitHubTeamMembershipForUserInOrg [-Org] <string> [-TeamSlug] <string> [-Username] <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveTeamMembershipForUserInOrg

## DESCRIPTION

The Remove-GitHubTeamMembershipForUserInOrg cmdlet invokes the DELETE method of the /orgs/{org}/teams/{team_slug}/memberships/{username} endpoint (Remove team membership for a user)

To remove a membership between a user and a team, the authenticated user must have 'admin' permissions to the team or be an owner of the organization that the team is associated with.
Removing team membership does not delete the user, it just removes their membership from the team.

Team synchronization is available for organizations using GitHub Enterprise Cloud.
For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.
[!NOTE]
When you have team synchronization set up for a team with your organization's identity provider (IdP), you will see an error if you attempt to use the API for making changes to the team's membership.
If you have access to manage group membership in your IdP, you can manage GitHub team membership through your identity provider, which automatically adds and removes team members in an organization.
For more information, see "Synchronizing teams between your identity provider and GitHub (https://docs.github.com/articles/synchronizing-teams-between-your-identity-provider-and-github/)."
[!NOTE]
You can also specify a team by 'org_id' and 'team_id' using the route 'DELETE /organizations/{org_id}/team/{team_id}/memberships/{username}'.

Endpoint: DELETE /orgs/{org}/teams/{team_slug}/memberships/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubTeamMembershipForUserInOrg -Org 'github' -TeamSlug 'justice-league' -Username 'octocat'
```

Invokes DELETE /orgs/{org}/teams/{team_slug}/memberships/{username}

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

OperationId: teams/remove-membership-for-user-in-org
Category: teams / members


## RELATED LINKS

- [](https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamMembershipForUserInOrg.html)
- [https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamMembershipForUserInOrg.html]()
{% endraw %}
