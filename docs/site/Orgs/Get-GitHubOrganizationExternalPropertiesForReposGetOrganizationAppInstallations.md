---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations
---
{% raw %}

# Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations

## SYNOPSIS

Get registered app installations for external custom properties

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations [-Org] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationExternalPropertiesForReposGetOrganizationAppInstallations

## DESCRIPTION

The Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations cmdlet invokes the GET method of the /orgs/{org}/properties/installations endpoint (Get registered app installations for external custom properties)

Gets the registered GitHub App installations used to read and write external custom properties for an organization.

A GitHub App installation token will only be able to see its own registration info, whereas an authenticated user will be able to see all registrations for the organization.

To use this endpoint, the authenticated caller must have the 'organization_external_properties_for_repos:admin' permission.

Endpoint: GET /orgs/{org}/properties/installations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations -Org 'github'
```

Invokes GET /orgs/{org}/properties/installations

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

OperationId: orgs/external-properties-for-repos-get-organization-app-installations
Category: orgs / custom-properties


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-registered-app-installations-for-external-custom-properties
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations.html)
- [https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-registered-app-installations-for-external-custom-properties
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations.html]()
{% endraw %}
