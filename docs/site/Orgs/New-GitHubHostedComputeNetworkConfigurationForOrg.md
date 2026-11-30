---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubHostedComputeNetworkConfigurationForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: New-GitHubHostedComputeNetworkConfigurationForOrg
---
{% raw %}

# New-GitHubHostedComputeNetworkConfigurationForOrg

## SYNOPSIS

Create a hosted compute network configuration for an organization

## SYNTAX

### Default (Default)

```
New-GitHubHostedComputeNetworkConfigurationForOrg [-Org] <string> -Name <string>
 -NetworkSettingsIds <string[]> [-ComputeService <string>] [-FailoverNetworkSettingsIds <string[]>]
 [-FailoverNetworkEnabled] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubHostedComputeNetworkConfigurationForOrg [-Org] <string> -Body <Object> [-Name <string>]
 [-NetworkSettingsIds <string[]>] [-ComputeService <string>]
 [-FailoverNetworkSettingsIds <string[]>] [-FailoverNetworkEnabled] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewHostedComputeNetworkConfigurationForOrg

## DESCRIPTION

The New-GitHubHostedComputeNetworkConfigurationForOrg cmdlet invokes the POST method of the /orgs/{org}/settings/network-configurations endpoint (Create a hosted compute network configuration for an organization)

Creates a hosted compute network configuration for an organization.

OAuth app tokens and personal access tokens (classic) need the 'write:network_configurations' scope to use this endpoint.

Endpoint: POST /orgs/{org}/settings/network-configurations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubHostedComputeNetworkConfigurationForOrg -Org 'github' -Name 'my-network-configuration' -NetworkSettingsIds 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/settings/network-configurations

### EXAMPLE 2

```powershell
New-GitHubHostedComputeNetworkConfigurationForOrg -Org 'github' -Body @{ name = 'my-network-configuration' }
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

### -ComputeService

The hosted compute service to use for the network configuration.

Body property [ compute_service ]

Allowed values:
'none', 'actions'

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

### -FailoverNetworkEnabled

Indicates whether the failover network resource is enabled.

Body property [ failover_network_enabled ]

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

### -FailoverNetworkSettingsIds

A list of identifiers of the failover network settings resources to use for the network configuration.
Exactly one resource identifier must be specified in the list.

Body property [ failover_network_settings_ids ]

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

### -Name

Name of the network configuration.
Must be between 1 and 100 characters and may only contain upper and lowercase letters a-z, numbers 0-9, '.', '-', and '_'.

Required unless -Body is used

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

### -NetworkSettingsIds

A list of identifiers of the network settings resources to use for the network configuration.
Exactly one resource identifier must be specified in the list.

Required unless -Body is used

Body property [ network_settings_ids ]

```yaml
Type: System.String[]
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

OperationId: hosted-compute/create-network-configuration-for-org
Category: orgs / network-configurations


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#create-a-hosted-compute-network-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubHostedComputeNetworkConfigurationForOrg.html)
- [https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#create-a-hosted-compute-network-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubHostedComputeNetworkConfigurationForOrg.html]()
{% endraw %}
