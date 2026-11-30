---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeSecurity
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise
---
{% raw %}

# Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise

## SYNOPSIS

Get default code security configurations for an enterprise

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise [-Enterprise] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeSecurityDefaultConfigurationsForEnterprise

## DESCRIPTION

The Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/code-security/configurations/defaults endpoint (Get default code security configurations for an enterprise)

Lists the default code security configurations for an enterprise.

The authenticated user must be an administrator of the enterprise in order to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'read:enterprise' scope to use this endpoint.

Endpoint: GET /enterprises/{enterprise}/code-security/configurations/defaults
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /enterprises/{enterprise}/code-security/configurations/defaults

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

OperationId: code-security/get-default-configurations-for-enterprise
Category: code-security / configurations


## RELATED LINKS

- [](https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-default-code-security-configurations-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise.html)
- [https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-default-code-security-configurations-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise.html]()
{% endraw %}
