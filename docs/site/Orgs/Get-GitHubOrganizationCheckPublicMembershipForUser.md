---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCheckPublicMembershipForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationCheckPublicMembershipForUser
---
{% raw %}

# Get-GitHubOrganizationCheckPublicMembershipForUser

## SYNOPSIS

Check public organization membership for a user

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationCheckPublicMembershipForUser [-Org] <string> [-Username] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationCheckPublicMembershipForUser

## DESCRIPTION

The Get-GitHubOrganizationCheckPublicMembershipForUser cmdlet invokes the GET method of the /orgs/{org}/public_members/{username} endpoint (Check public organization membership for a user)

Check if the provided user is a public member of the organization.

Endpoint: GET /orgs/{org}/public_members/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationCheckPublicMembershipForUser -Org 'github' -Username 'octocat'
```

Invokes GET /orgs/{org}/public_members/{username}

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

OperationId: orgs/check-public-membership-for-user
Category: orgs / members
Boolean endpoint: returns $true for a 204 response & $false for a 404 response


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#check-public-organization-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCheckPublicMembershipForUser.html)
- [https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#check-public-organization-membership-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCheckPublicMembershipForUser.html]()
{% endraw %}
