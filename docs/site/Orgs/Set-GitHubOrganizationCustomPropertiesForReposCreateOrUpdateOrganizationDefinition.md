---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition
---
{% raw %}

# Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition

## SYNOPSIS

Create or update a custom property for an organization

## SYNTAX

### Default (Default)

```
Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition [-Org] <string>
 [-CustomPropertyName] <string> -ValueType <string> [-Required] [-DefaultValue <Object>]
 [-Description <string>] [-AllowedValues <string[]>] [-ValuesEditableBy <string>] [-Regex <string>]
 [-RequireExplicitValues] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition [-Org] <string>
 [-CustomPropertyName] <string> -Body <Object> [-ValueType <string>] [-Required]
 [-DefaultValue <Object>] [-Description <string>] [-AllowedValues <string[]>]
 [-ValuesEditableBy <string>] [-Regex <string>] [-RequireExplicitValues] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition

## DESCRIPTION

The Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition cmdlet invokes the PUT method of the /orgs/{org}/properties/schema/{custom_property_name} endpoint (Create or update a custom property for an organization)

Creates a new or updates an existing custom property that is defined for an organization.

To use this endpoint, the authenticated user must be one of:
- An administrator for the organization.
- A user, or a user on a team, with the fine-grained permission of 'custom_properties_org_definitions_manager' in the organization.

Endpoint: PUT /orgs/{org}/properties/schema/{custom_property_name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -ValueType 'string' -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/properties/schema/{custom_property_name}

### EXAMPLE 2

```powershell
' -Body @{ value_type = 'string' }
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

### -AllowedValues

An ordered list of the allowed values of the property.
The property can have up to 200 allowed values.

Body property [ allowed_values ]

```yaml
Type: System.String[]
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

### -CustomPropertyName

The custom property name

Path parameter [ custom_property_name ]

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

### -DefaultValue

Default value of the property

Body property [ default_value ]

```yaml
Type: System.Object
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

### -Description

Short description of the property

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

### -Regex

A regular expression (RE2 syntax) that values of the property must match.
Only supported for properties with a 'value_type' of 'string'.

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

### -Required

Whether the property is required.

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

### -RequireExplicitValues

Whether setting properties values is mandatory

Body property [ require_explicit_values ]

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

### -ValuesEditableBy

Who can edit the values of the property

Body property [ values_editable_by ]

Allowed values:
'org_actors', 'org_and_repo_actors'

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

### -ValueType

The type of the value for the property

Required unless -Body is used

Body property [ value_type ]

Allowed values:
'string', 'single_select', 'multi_select', 'true_false', 'url'

```yaml
Type: System.String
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

OperationId: orgs/custom-properties-for-repos-create-or-update-organization-definition
Category: orgs / custom-properties


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-a-custom-property-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition.html)
- [https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-a-custom-property-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition.html]()
{% endraw %}
