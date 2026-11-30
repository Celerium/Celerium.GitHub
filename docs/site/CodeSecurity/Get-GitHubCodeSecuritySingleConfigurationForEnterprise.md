---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecuritySingleConfigurationForEnterprise.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeSecurity
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeSecuritySingleConfigurationForEnterprise
---
{% raw %}

# Get-GitHubCodeSecuritySingleConfigurationForEnterprise

## SYNOPSIS

Retrieve a code security configuration of an enterprise

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeSecuritySingleConfigurationForEnterprise [-Enterprise] <string>
 [-ConfigurationId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeSecuritySingleConfigurationForEnterprise

## DESCRIPTION

The Get-GitHubCodeSecuritySingleConfigurationForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/code-security/configurations/{configuration_id} endpoint (Retrieve a code security configuration of an enterprise)

Gets a code security configuration available in an enterprise.

The authenticated user must be an administrator of the enterprise in order to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'read:enterprise' scope to use this endpoint.

Endpoint: GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -ConfigurationId 1
```

Invokes GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}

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

### -ConfigurationId

The unique identifier of the code security configuration.

Path parameter [ configuration_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: code-security/get-single-configuration-for-enterprise
Category: code-security / configurations
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#retrieve-a-code-security-configuration-of-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecuritySingleConfigurationForEnterprise.html)
- [https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#retrieve-a-code-security-configuration-of-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecuritySingleConfigurationForEnterprise.html]()
{% endraw %}
