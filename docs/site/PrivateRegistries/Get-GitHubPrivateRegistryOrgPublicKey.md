---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/PrivateRegistries/Get-GitHubPrivateRegistryOrgPublicKey.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: PrivateRegistries
PlatyPS schema version: 2024-05-01
title: Get-GitHubPrivateRegistryOrgPublicKey
---
{% raw %}

# Get-GitHubPrivateRegistryOrgPublicKey

## SYNOPSIS

Get private registries public key for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubPrivateRegistryOrgPublicKey [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPrivateRegistryOrgPublicKey

## DESCRIPTION

The Get-GitHubPrivateRegistryOrgPublicKey cmdlet invokes the GET method of the /orgs/{org}/private-registries/public-key endpoint (Get private registries public key for an organization)

Gets the org public key, which is needed to encrypt private registry secrets.
You need to encrypt a secret before you can create or update secrets.

OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/private-registries/public-key
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubPrivateRegistryOrgPublicKey -Org 'github'
```

Invokes GET /orgs/{org}/private-registries/public-key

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

OperationId: private-registries/get-org-public-key
Category: private-registries / organization-configurations


## RELATED LINKS

- [](https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#get-private-registries-public-key-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/PrivateRegistries/Get-GitHubPrivateRegistryOrgPublicKey.html)
- [https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#get-private-registries-public-key-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/PrivateRegistries/Get-GitHubPrivateRegistryOrgPublicKey.html]()
{% endraw %}
