---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Set-GitHubCodeScanningAiScanEnablementForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeScanning
PlatyPS schema version: 2024-05-01
title: Set-GitHubCodeScanningAiScanEnablementForOrg
---
{% raw %}

# Set-GitHubCodeScanningAiScanEnablementForOrg

## SYNOPSIS

Update the AI Scan setting for an organization

## SYNTAX

### __AllParameterSets

```
Set-GitHubCodeScanningAiScanEnablementForOrg [-Org] <string> [-PrScan <string>]
 [-RepositoryScan <string>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCodeScanningAiScanEnablementForOrg

## DESCRIPTION

The Set-GitHubCodeScanningAiScanEnablementForOrg cmdlet invokes the PATCH method of the /orgs/{org}/code-scanning/ai-scan endpoint (Update the AI Scan setting for an organization)

Updates the AI Scan setting stored on an organization.

The organization respects the enterprise policy, so enabling is rejected when the enterprise disallows AI Scan.

OAuth app tokens and personal access tokens (classic) need the 'admin:org', 'repo', or 'write:org' scope to use this endpoint.
Organization owners can use 'admin:org' or 'repo'; security managers need 'write:org'.

Endpoint: PATCH /orgs/{org}/code-scanning/ai-scan
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCodeScanningAiScanEnablementForOrg -Org 'github'
```

Invokes PATCH /orgs/{org}/code-scanning/ai-scan

### EXAMPLE 2

```powershell
Set-GitHubCodeScanningAiScanEnablementForOrg -Org 'github' -Body @{ pr_scan = 'enabled' }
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

### -PrScan

Whether AI Scan on pull requests is enabled for the organization.
Organization respects enterprise policy.
Disabled organizations prevent repositories from enabling AI Scan.
Enabled organizations enable AI Scan for their repositories, but individual repositories can opt out.

Body property [ pr_scan ]

Allowed values:
'enabled', 'disabled'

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

### -RepositoryScan

Whether the full repository AI Scan is enabled for the organization.
Organization respects enterprise policy.
Disabled organizations prevent repositories from enabling the full repository AI Scan.
Enabled organizations enable it for their repositories, but individual repositories can opt out.

Body property [ repository_scan ]

Allowed values:
'enabled', 'disabled'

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

OperationId: code-scanning/update-ai-scan-enablement-for-org
Category: code-scanning / code-scanning


## RELATED LINKS

- [](https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-the-ai-scan-setting-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Set-GitHubCodeScanningAiScanEnablementForOrg.html)
- [https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-the-ai-scan-setting-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Set-GitHubCodeScanningAiScanEnablementForOrg.html]()
{% endraw %}
