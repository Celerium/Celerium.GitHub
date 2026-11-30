---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubOidcCustomPropertyInclusionForEnterprise.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Remove-GitHubOidcCustomPropertyInclusionForEnterprise
---
{% raw %}

# Remove-GitHubOidcCustomPropertyInclusionForEnterprise

## SYNOPSIS

Delete an OIDC custom property inclusion for an enterprise

## SYNTAX

### __AllParameterSets

```
Remove-GitHubOidcCustomPropertyInclusionForEnterprise [-Enterprise] <string>
 [-CustomPropertyName] <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveOidcCustomPropertyInclusionForEnterprise

## DESCRIPTION

The Remove-GitHubOidcCustomPropertyInclusionForEnterprise cmdlet invokes the DELETE method of the /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name} endpoint (Delete an OIDC custom property inclusion for an enterprise)

Removes a repository custom property from being included in the OIDC token for repository actions in an enterprise.

OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

Endpoint: DELETE /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -CustomPropertyName '<custom_property_name>'
```

Invokes DELETE /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}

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

### -CustomPropertyName

The name of the custom property to remove from OIDC token inclusion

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

### -Enterprise

The slug version of the enterprise name.

Path parameter [ enterprise ]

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

OperationId: oidc/delete-oidc-custom-property-inclusion-for-enterprise
Category: actions / oidc
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubOidcCustomPropertyInclusionForEnterprise.html)
- [https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubOidcCustomPropertyInclusionForEnterprise.html]()
{% endraw %}
