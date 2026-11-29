---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubHostedComputeNetworkConfigurationForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubHostedComputeNetworkConfigurationForOrg
---
{% raw %}

# Get-GitHubHostedComputeNetworkConfigurationForOrg

## SYNOPSIS

Get a hosted compute network configuration for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubHostedComputeNetworkConfigurationForOrg [-Org] <string> [-NetworkConfigurationId] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHHostedComputeNetworkConfigurationForOrg

## DESCRIPTION

The Get-GitHubHostedComputeNetworkConfigurationForOrg cmdlet invokes the GET method of the /orgs/{org}/settings/network-configurations/{network_configuration_id} endpoint (Get a hosted compute network configuration for an organization)

Gets a hosted compute network configuration configured in an organization.

OAuth app tokens and personal access tokens (classic) need the 'read:network_configurations' scope to use this endpoint.

Endpoint: GET /orgs/{org}/settings/network-configurations/{network_configuration_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /orgs/{org}/settings/network-configurations/{network_configuration_id}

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

### -NetworkConfigurationId

Unique identifier of the hosted compute network configuration.

Path parameter [ network_configuration_id ]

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

OperationId: hosted-compute/get-network-configuration-for-org
Category: orgs / network-configurations


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#get-a-hosted-compute-network-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubHostedComputeNetworkConfigurationForOrg.html)
- [https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#get-a-hosted-compute-network-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubHostedComputeNetworkConfigurationForOrg.html]()
{% endraw %}
