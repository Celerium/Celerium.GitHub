---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationMembershipForUser
---
{% raw %}

# Get-GitHubOrganizationMembershipForUser

## SYNOPSIS

Get organization membership for a user

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationMembershipForUser [-Org] <string> [-Username] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationMembershipForUser

## DESCRIPTION

The Get-GitHubOrganizationMembershipForUser cmdlet invokes the GET method of the /orgs/{org}/memberships/{username} endpoint (Get organization membership for a user)

In order to get a user's membership with an organization, the authenticated user must be an organization member.
The 'state' parameter in the response can be used to identify the user's membership status.

Endpoint: GET /orgs/{org}/memberships/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationMembershipForUser -Org 'github' -Username 'octocat'
```

Invokes GET /orgs/{org}/memberships/{username}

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

OperationId: orgs/get-membership-for-user
Category: orgs / members


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-organization-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipForUser.html)
- [https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-organization-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipForUser.html]()
{% endraw %}
