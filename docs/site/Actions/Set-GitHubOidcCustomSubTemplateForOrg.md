---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubOidcCustomSubTemplateForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Set-GitHubOidcCustomSubTemplateForOrg
---
{% raw %}

# Set-GitHubOidcCustomSubTemplateForOrg

## SYNOPSIS

Set the customization template for an OIDC subject claim for an organization

## SYNTAX

### __AllParameterSets

```
Set-GitHubOidcCustomSubTemplateForOrg [-Org] <string> [-IncludeClaimKeys <string[]>]
 [-UseImmutableSubject] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetOidcCustomSubTemplateForOrg

## DESCRIPTION

The Set-GitHubOidcCustomSubTemplateForOrg cmdlet invokes the PUT method of the /orgs/{org}/actions/oidc/customization/sub endpoint (Set the customization template for an OIDC subject claim for an organization)

Creates or updates the customization template for an OpenID Connect (OIDC) subject claim.

OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

Endpoint: PUT /orgs/{org}/actions/oidc/customization/sub
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubOidcCustomSubTemplateForOrg -Org 'github'
```

Invokes PUT /orgs/{org}/actions/oidc/customization/sub

### EXAMPLE 2

```powershell
Set-GitHubOidcCustomSubTemplateForOrg -Org 'github' -Body @{ include_claim_keys = 'value1', 'value2' }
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

### -IncludeClaimKeys

Array of unique strings.
Each claim key can only contain alphanumeric characters and underscores.

Body property [ include_claim_keys ]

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

### -UseImmutableSubject

Whether to opt in to the immutable OIDC subject claim format for the organization.
When 'true', new OIDC tokens will use a stable, repository-ID-based 'sub' claim instead of the name-based format.

Body property [ use_immutable_subject ]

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

OperationId: oidc/update-oidc-custom-sub-template-for-org
Category: actions / oidc


## RELATED LINKS

- [](https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubOidcCustomSubTemplateForOrg.html)
- [https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubOidcCustomSubTemplateForOrg.html]()
{% endraw %}
