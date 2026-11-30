---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityConfiguration.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeSecurity
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeSecurityConfiguration
---
{% raw %}

# Get-GitHubCodeSecurityConfiguration

## SYNOPSIS

Get a code security configuration

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeSecurityConfiguration [-Org] <string> [-ConfigurationId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeSecurityConfiguration

## DESCRIPTION

The Get-GitHubCodeSecurityConfiguration cmdlet invokes the GET method of the /orgs/{org}/code-security/configurations/{configuration_id} endpoint (Get a code security configuration)

Gets a code security configuration available in an organization.

The authenticated user must be an administrator or security manager for the organization to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/code-security/configurations/{configuration_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodeSecurityConfiguration -Org 'github' -ConfigurationId 1
```

Invokes GET /orgs/{org}/code-security/configurations/{configuration_id}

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: code-security/get-configuration
Category: code-security / configurations


## RELATED LINKS

- [](https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-a-code-security-configuration
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityConfiguration.html)
- [https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-a-code-security-configuration
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityConfiguration.html]()
{% endraw %}
