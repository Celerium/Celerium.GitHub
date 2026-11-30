---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationMembershipForAuthenticatedUser
---
{% raw %}

# Get-GitHubOrganizationMembershipForAuthenticatedUser

## SYNOPSIS

Get an organization membership for the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationMembershipForAuthenticatedUser [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationMembershipForAuthenticatedUser

## DESCRIPTION

The Get-GitHubOrganizationMembershipForAuthenticatedUser cmdlet invokes the GET method of the /user/memberships/orgs/{org} endpoint (Get an organization membership for the authenticated user)

If the authenticated user is an active or pending member of the organization, this endpoint will return the user's membership.
If the authenticated user is not affiliated with the organization, a '404' is returned.
This endpoint will return a '403' if the request is made by a GitHub App that is blocked by the organization.

Endpoint: GET /user/memberships/orgs/{org}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationMembershipForAuthenticatedUser -Org 'github'
```

Invokes GET /user/memberships/orgs/{org}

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

OperationId: orgs/get-membership-for-authenticated-user
Category: orgs / members


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-an-organization-membership-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipForAuthenticatedUser.html)
- [https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-an-organization-membership-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipForAuthenticatedUser.html]()
{% endraw %}
