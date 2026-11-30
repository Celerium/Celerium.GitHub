---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationRevokeAllOrgRolesTeam.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Remove-GitHubOrganizationRevokeAllOrgRolesTeam
---
{% raw %}

# Remove-GitHubOrganizationRevokeAllOrgRolesTeam

## SYNOPSIS

Remove all organization roles for a team

## SYNTAX

### __AllParameterSets

```
Remove-GitHubOrganizationRevokeAllOrgRolesTeam [-Org] <string> [-TeamSlug] <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveOrganizationRevokeAllOrgRolesTeam

## DESCRIPTION

The Remove-GitHubOrganizationRevokeAllOrgRolesTeam cmdlet invokes the DELETE method of the /orgs/{org}/organization-roles/teams/{team_slug} endpoint (Remove all organization roles for a team)

Removes all assigned organization roles from a team.
For more information on organization roles, see "Using organization roles (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/using-organization-roles)."

The authenticated user must be an administrator for the organization to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: DELETE /orgs/{org}/organization-roles/teams/{team_slug}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubOrganizationRevokeAllOrgRolesTeam -Org 'github' -TeamSlug 'justice-league'
```

Invokes DELETE /orgs/{org}/organization-roles/teams/{team_slug}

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

OperationId: orgs/revoke-all-org-roles-team
Category: orgs / organization-roles


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-all-organization-roles-for-a-team
https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationRevokeAllOrgRolesTeam.html)
- [https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-all-organization-roles-for-a-team
https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationRevokeAllOrgRolesTeam.html]()
{% endraw %}
