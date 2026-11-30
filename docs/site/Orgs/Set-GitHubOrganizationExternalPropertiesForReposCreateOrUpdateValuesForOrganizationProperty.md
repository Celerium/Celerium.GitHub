---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty
---
{% raw %}

# Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty

## SYNOPSIS

Create or update external custom property values for a property across organization repositories

## SYNTAX

### Default (Default)

```
Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty
 [-Org] <string> [-PropertyName] <string> -RepositoryValues <Object[]> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

### Body

```
Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty
 [-Org] <string> [-PropertyName] <string> -Body <Object> [-RepositoryValues <Object[]>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty

## DESCRIPTION

The Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty cmdlet invokes the PATCH method of the /orgs/{org}/properties/installations/values/{property_name} endpoint (Create or update external custom property values for a property across organization repositories)

Create new or update existing external custom property values for a single named property across repositories that belong to an organization.

Up to 100 repository values can be updated in a single request.
Repositories not included in the request are left unchanged.

Using a value of 'null' for a repository will remove or 'unset' the property value for that repository.
A request that only contains 'null' values for a property that does not yet exist is a no-op.

To use this endpoint, the authenticated GitHub App must have the 'organization_external_properties_for_repos:write' permission.

Endpoint: PATCH /orgs/{org}/properties/installations/values/{property_name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -RepositoryValues @(@{ key = 'value' }) -Body @{ key = 'value' }
```

Invokes PATCH /orgs/{org}/properties/installations/values/{property_name}

### EXAMPLE 2

```powershell
' -Body @{ repository_values = @(@{ key = 'value' }) }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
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

### -PropertyName

The name of the external custom property

Path parameter [ property_name ]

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

### -RepositoryValues

The names of repositories and the values that the named external custom property will be set to.

Required unless -Body is used

Body property [ repository_values ]

```yaml
Type: System.Object[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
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

OperationId: orgs/external-properties-for-repos-create-or-update-values-for-organization-property
Category: orgs / custom-properties


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-external-custom-property-values-for-a-property-across-organization-repositories
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty.html)
- [https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-external-custom-property-values-for-a-property-across-organization-repositories
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty.html]()
{% endraw %}
