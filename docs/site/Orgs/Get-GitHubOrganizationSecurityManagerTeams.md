---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationSecurityManagerTeams.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationSecurityManagerTeams
---
{% raw %}

# Get-GitHubOrganizationSecurityManagerTeams

## SYNOPSIS

List security manager teams

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationSecurityManagerTeams [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationSecurityManagerTeams

## DESCRIPTION

The Get-GitHubOrganizationSecurityManagerTeams cmdlet invokes the GET method of the /orgs/{org}/security-managers endpoint (List security manager teams)

[!WARNING]
Closing down notice: This operation is closing down and will be removed starting January 1, 2026.
Please use the "Organization Roles (https://docs.github.com/rest/orgs/organization-roles)" endpoints instead.

Endpoint: GET /orgs/{org}/security-managers
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationSecurityManagerTeams -Org 'github'
```

Invokes GET /orgs/{org}/security-managers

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

OperationId: orgs/list-security-manager-teams
Category: orgs / security-managers
Deprecated: this endpoint is deprecated by GitHub


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#list-security-manager-teams
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationSecurityManagerTeams.html)
- [https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#list-security-manager-teams
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationSecurityManagerTeams.html]()
{% endraw %}
