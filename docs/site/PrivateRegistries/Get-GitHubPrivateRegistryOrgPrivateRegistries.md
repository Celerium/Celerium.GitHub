---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/PrivateRegistries/Get-GitHubPrivateRegistryOrgPrivateRegistries.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: PrivateRegistries
PlatyPS schema version: 2024-05-01
title: Get-GitHubPrivateRegistryOrgPrivateRegistries
---
{% raw %}

# Get-GitHubPrivateRegistryOrgPrivateRegistries

## SYNOPSIS

List private registries for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubPrivateRegistryOrgPrivateRegistries [-Org] <string> [-PerPage <long>] [-Page <long>]
 [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPrivateRegistryOrgPrivateRegistries

## DESCRIPTION

The Get-GitHubPrivateRegistryOrgPrivateRegistries cmdlet invokes the GET method of the /orgs/{org}/private-registries endpoint (List private registries for an organization)

Lists all private registry configurations available at the organization-level without revealing their encrypted
values.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/private-registries
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubPrivateRegistryOrgPrivateRegistries -Org 'github'
```

Invokes GET /orgs/{org}/private-registries

### EXAMPLE 2

```powershell
Get-GitHubPrivateRegistryOrgPrivateRegistries -Org 'github' -AllResults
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

OperationId: private-registries/list-org-private-registries
Category: private-registries / organization-configurations


## RELATED LINKS

- [](https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#list-private-registries-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/PrivateRegistries/Get-GitHubPrivateRegistryOrgPrivateRegistries.html)
- [https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#list-private-registries-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/PrivateRegistries/Get-GitHubPrivateRegistryOrgPrivateRegistries.html]()
{% endraw %}
