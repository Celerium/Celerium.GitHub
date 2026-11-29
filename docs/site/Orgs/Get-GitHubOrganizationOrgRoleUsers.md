---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRoleUsers.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationOrgRoleUsers
---
{% raw %}

# Get-GitHubOrganizationOrgRoleUsers

## SYNOPSIS

List users that are assigned to an organization role

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationOrgRoleUsers [-Org] <string> [-RoleId] <long> [-PerPage <long>] [-Page <long>]
 [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationOrgRoleUsers

## DESCRIPTION

The Get-GitHubOrganizationOrgRoleUsers cmdlet invokes the GET method of the /orgs/{org}/organization-roles/{role_id}/users endpoint (List users that are assigned to an organization role)

Lists organization members that are assigned to an organization role.
For more information on organization roles, see "Using organization roles (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/using-organization-roles)."

To use this endpoint, you must be an administrator for the organization.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/organization-roles/{role_id}/users
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationOrgRoleUsers -Org 'github' -RoleId 1
```

Invokes GET /orgs/{org}/organization-roles/{role_id}/users

### EXAMPLE 2

```powershell
Get-GitHubOrganizationOrgRoleUsers -Org 'github' -RoleId 1 -AllResults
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

### -RoleId

The unique identifier of the role.

Path parameter [ role_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: orgs/list-org-role-users
Category: orgs / organization-roles


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#list-users-that-are-assigned-to-an-organization-role
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRoleUsers.html)
- [https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#list-users-that-are-assigned-to-an-organization-role
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRoleUsers.html]()
{% endraw %}
