---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityDefaultConfigurations.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeSecurity
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeSecurityDefaultConfigurations
---
{% raw %}

# Get-GitHubCodeSecurityDefaultConfigurations

## SYNOPSIS

Get default code security configurations

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeSecurityDefaultConfigurations [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeSecurityDefaultConfigurations

## DESCRIPTION

The Get-GitHubCodeSecurityDefaultConfigurations cmdlet invokes the GET method of the /orgs/{org}/code-security/configurations/defaults endpoint (Get default code security configurations)

Lists the default code security configurations for an organization.

The authenticated user must be an administrator or security manager for the organization to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/code-security/configurations/defaults
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodeSecurityDefaultConfigurations -Org 'github'
```

Invokes GET /orgs/{org}/code-security/configurations/defaults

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

OperationId: code-security/get-default-configurations
Category: code-security / configurations


## RELATED LINKS

- [](https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-default-code-security-configurations
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityDefaultConfigurations.html)
- [https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-default-code-security-configurations
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityDefaultConfigurations.html]()
{% endraw %}
