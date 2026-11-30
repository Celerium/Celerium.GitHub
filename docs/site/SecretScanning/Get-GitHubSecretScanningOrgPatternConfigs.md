---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningOrgPatternConfigs.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecretScanning
PlatyPS schema version: 2024-05-01
title: Get-GitHubSecretScanningOrgPatternConfigs
---
{% raw %}

# Get-GitHubSecretScanningOrgPatternConfigs

## SYNOPSIS

List organization pattern configurations

## SYNTAX

### __AllParameterSets

```
Get-GitHubSecretScanningOrgPatternConfigs [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSecretScanningOrgPatternConfigs

## DESCRIPTION

The Get-GitHubSecretScanningOrgPatternConfigs cmdlet invokes the GET method of the /orgs/{org}/secret-scanning/pattern-configurations endpoint (List organization pattern configurations)

Lists the secret scanning pattern configurations for an organization.

Personal access tokens (classic) need the 'read:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/secret-scanning/pattern-configurations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubSecretScanningOrgPatternConfigs -Org 'github'
```

Invokes GET /orgs/{org}/secret-scanning/pattern-configurations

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

OperationId: secret-scanning/list-org-pattern-configs
Category: secret-scanning / push-protection


## RELATED LINKS

- [](https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#list-organization-pattern-configurations
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningOrgPatternConfigs.html)
- [https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#list-organization-pattern-configurations
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningOrgPatternConfigs.html]()
{% endraw %}
