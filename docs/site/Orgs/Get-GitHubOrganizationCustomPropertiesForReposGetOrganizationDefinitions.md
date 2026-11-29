---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions
---
{% raw %}

# Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions

## SYNOPSIS

Get all custom properties for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions [-Org] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationCustomPropertiesForReposGetOrganizationDefinitions

## DESCRIPTION

The Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions cmdlet invokes the GET method of the /orgs/{org}/properties/schema endpoint (Get all custom properties for an organization)

Gets all custom properties defined for an organization.
Organization members can read these properties.

Endpoint: GET /orgs/{org}/properties/schema
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions -Org 'github'
```

Invokes GET /orgs/{org}/properties/schema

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

OperationId: orgs/custom-properties-for-repos-get-organization-definitions
Category: orgs / custom-properties


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-all-custom-properties-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions.html)
- [https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-all-custom-properties-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions.html]()
{% endraw %}
