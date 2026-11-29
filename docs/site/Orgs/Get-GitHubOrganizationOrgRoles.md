---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRoles.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationOrgRoles
---
{% raw %}

# Get-GitHubOrganizationOrgRoles

## SYNOPSIS

Get all organization roles for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationOrgRoles [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationOrgRoles

## DESCRIPTION

The Get-GitHubOrganizationOrgRoles cmdlet invokes the GET method of the /orgs/{org}/organization-roles endpoint (Get all organization roles for an organization)

Lists the organization roles available in this organization.
For more information on organization roles, see "Using organization roles (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/using-organization-roles)."

To use this endpoint, the authenticated user must be one of:

- An administrator for the organization.
- An organization member (or a member of a team) assigned a custom organization role that includes the View organization roles ('read_organization_custom_org_role') permission.
For more information, see "Permissions for organization access (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/permissions-of-custom-organization-roles#permissions-for-organization-access)."

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/organization-roles
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationOrgRoles -Org 'github'
```

Invokes GET /orgs/{org}/organization-roles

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

OperationId: orgs/list-org-roles
Category: orgs / organization-roles


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#get-all-organization-roles-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRoles.html)
- [https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#get-all-organization-roles-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRoles.html]()
{% endraw %}
