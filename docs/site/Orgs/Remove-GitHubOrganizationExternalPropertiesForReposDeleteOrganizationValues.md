---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues
---
{% raw %}

# Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues

## SYNOPSIS

Remove all external custom property values for a property across all organization repositories

## SYNTAX

### __AllParameterSets

```
Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues [-Org] <string>
 [-PropertyName] <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveOrganizationExternalPropertiesForReposDeleteOrganizationValues

## DESCRIPTION

The Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues cmdlet invokes the DELETE method of the /orgs/{org}/properties/installations/values/{property_name} endpoint (Remove all external custom property values for a property across all organization repositories)

Removes all external custom property values for a specified property name across all repositories that belong to an organization.

To use this endpoint, the authenticated GitHub App must have the 'organization_external_properties_for_repos:write' permission.

Endpoint: DELETE /orgs/{org}/properties/installations/values/{property_name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes DELETE /orgs/{org}/properties/installations/values/{property_name}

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

OperationId: orgs/external-properties-for-repos-delete-organization-values
Category: orgs / custom-properties


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#remove-all-external-custom-property-values-for-a-property-across-all-organization-repositories
https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues.html)
- [https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#remove-all-external-custom-property-values-for-a-property-across-all-organization-repositories
https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues.html]()
{% endraw %}
