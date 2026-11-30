---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAiScanEnablementForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeScanning
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeScanningAiScanEnablementForOrg
---
{% raw %}

# Get-GitHubCodeScanningAiScanEnablementForOrg

## SYNOPSIS

Get the AI Scan setting for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeScanningAiScanEnablementForOrg [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeScanningAiScanEnablementForOrg

## DESCRIPTION

The Get-GitHubCodeScanningAiScanEnablementForOrg cmdlet invokes the GET method of the /orgs/{org}/code-scanning/ai-scan endpoint (Get the AI Scan setting for an organization)

Gets the AI Scan setting stored on an organization.

The response reports the value stored on the organization.
Organization respects enterprise policy.

The authenticated user must be an owner or security manager for the organization to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'admin:org', 'repo', or 'write:org' scope to use this endpoint.
Organization owners can use 'admin:org' or 'repo'; security managers need 'write:org'.

Endpoint: GET /orgs/{org}/code-scanning/ai-scan
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodeScanningAiScanEnablementForOrg -Org 'github'
```

Invokes GET /orgs/{org}/code-scanning/ai-scan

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

OperationId: code-scanning/get-ai-scan-enablement-for-org
Category: code-scanning / code-scanning


## RELATED LINKS

- [](https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-ai-scan-setting-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAiScanEnablementForOrg.html)
- [https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-ai-scan-setting-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAiScanEnablementForOrg.html]()
{% endraw %}
