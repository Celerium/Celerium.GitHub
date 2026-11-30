---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Set-GitHubSecretScanningOrgPatternConfigs.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecretScanning
PlatyPS schema version: 2024-05-01
title: Set-GitHubSecretScanningOrgPatternConfigs
---
{% raw %}

# Set-GitHubSecretScanningOrgPatternConfigs

## SYNOPSIS

Update organization pattern configurations

## SYNTAX

### __AllParameterSets

```
Set-GitHubSecretScanningOrgPatternConfigs [-Org] <string> [-PatternConfigVersion <string>]
 [-ProviderPatternSettings <Object[]>] [-CustomPatternSettings <Object[]>] [-Body <Object>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetSecretScanningOrgPatternConfigs

## DESCRIPTION

The Set-GitHubSecretScanningOrgPatternConfigs cmdlet invokes the PATCH method of the /orgs/{org}/secret-scanning/pattern-configurations endpoint (Update organization pattern configurations)

Updates the secret scanning pattern configurations for an organization.

Personal access tokens (classic) need the 'write:org' scope to use this endpoint.

Endpoint: PATCH /orgs/{org}/secret-scanning/pattern-configurations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubSecretScanningOrgPatternConfigs -Org 'github'
```

Invokes PATCH /orgs/{org}/secret-scanning/pattern-configurations

### EXAMPLE 2

```powershell
Set-GitHubSecretScanningOrgPatternConfigs -Org 'github' -Body @{ pattern_config_version = '0ujsswThIGTUYm2K8FjOOfXtY1K' }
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

### -CustomPatternSettings

Pattern settings for custom patterns.

Body property [ custom_pattern_settings ]

```yaml
Type: System.Object[]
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

### -PatternConfigVersion

The version of the entity.
This is used to confirm you're updating the current version of the entity and mitigate unintentionally overriding someone else's update.

Body property [ pattern_config_version ]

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

### -ProviderPatternSettings

Pattern settings for provider patterns.

Body property [ provider_pattern_settings ]

```yaml
Type: System.Object[]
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

OperationId: secret-scanning/update-org-pattern-configs
Category: secret-scanning / push-protection


## RELATED LINKS

- [](https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#update-organization-pattern-configurations
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Set-GitHubSecretScanningOrgPatternConfigs.html)
- [https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#update-organization-pattern-configurations
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Set-GitHubSecretScanningOrgPatternConfigs.html]()
{% endraw %}
