---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddMemberLegacy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Set-GitHubTeamAddMemberLegacy
---
{% raw %}

# Set-GitHubTeamAddMemberLegacy

## SYNOPSIS

Add team member (Legacy)

## SYNTAX

### __AllParameterSets

```
Set-GitHubTeamAddMemberLegacy [-TeamId] <long> [-Username] <string> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetTeamAddMemberLegacy

## DESCRIPTION

The Set-GitHubTeamAddMemberLegacy cmdlet invokes the PUT method of the /teams/{team_id}/members/{username} endpoint (Add team member (Legacy))

The "Add team member" endpoint (described below) is closing down.

We recommend using the Add or update team membership for a user (https://docs.github.com/rest/teams/members#add-or-update-team-membership-for-a-user) endpoint instead.
It allows you to invite new organization members to your teams.

Team synchronization is available for organizations using GitHub Enterprise Cloud.
For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

To add someone to a team, the authenticated user must be an organization owner or a team maintainer in the team they're changing.
The person being added to the team must be a member of the team's organization.
[!NOTE]
When you have team synchronization set up for a team with your organization's identity provider (IdP), you will see an error if you attempt to use the API for making changes to the team's membership.
If you have access to manage group membership in your IdP, you can manage GitHub team membership through your identity provider, which automatically adds and removes team members in an organization.
For more information, see "Synchronizing teams between your identity provider and GitHub (https://docs.github.com/articles/synchronizing-teams-between-your-identity-provider-and-github/)."

Note that you'll need to set 'Content-Length' to zero when calling out to this endpoint.
For more information, see "HTTP method (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#http-method)."

Endpoint: PUT /teams/{team_id}/members/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubTeamAddMemberLegacy -TeamId 1 -Username 'octocat'
```

Invokes PUT /teams/{team_id}/members/{username}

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

### System.Int64

{{ Fill in the Description }}

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: teams/add-member-legacy
Category: teams / members
Deprecated: this endpoint is deprecated by GitHub


## RELATED LINKS

- [](https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-team-member-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddMemberLegacy.html)
- [https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-team-member-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddMemberLegacy.html]()
{% endraw %}
