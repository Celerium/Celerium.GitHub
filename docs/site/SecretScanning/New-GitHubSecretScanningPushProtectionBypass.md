---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecretScanning/New-GitHubSecretScanningPushProtectionBypass.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecretScanning
PlatyPS schema version: 2024-05-01
title: New-GitHubSecretScanningPushProtectionBypass
---
{% raw %}

# New-GitHubSecretScanningPushProtectionBypass

## SYNOPSIS

Create a push protection bypass

## SYNTAX

### Default (Default)

```
New-GitHubSecretScanningPushProtectionBypass [-Owner] <string> [-Repo] <string> -Reason <string>
 -PlaceholderId <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubSecretScanningPushProtectionBypass [-Owner] <string> [-Repo] <string> -Body <Object>
 [-Reason <string>] [-PlaceholderId <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewSecretScanningPushProtectionBypass

## DESCRIPTION

The New-GitHubSecretScanningPushProtectionBypass cmdlet invokes the POST method of the /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses endpoint (Create a push protection bypass)

Creates a bypass for a previously push protected secret.

The authenticated user must be the original author of the committed secret.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: POST /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubSecretScanningPushProtectionBypass -Owner 'octocat' -Repo 'Hello-World' -Reason 'false_positive' -PlaceholderId '2k4dM4tseyC5lPIsjl5emX9sPNk' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses

### EXAMPLE 2

```powershell
New-GitHubSecretScanningPushProtectionBypass -Owner 'octocat' -Repo 'Hello-World' -Body @{ reason = 'false_positive' }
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

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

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

### -PlaceholderId

The ID of the push protection bypass placeholder.
This value is returned on any push protected routes.

Required unless -Body is used

Body property [ placeholder_id ]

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

### -Reason

The reason for bypassing push protection.

Required unless -Body is used

Allowed values:
'false_positive', 'used_in_tests', 'will_fix_later'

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

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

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

OperationId: secret-scanning/create-push-protection-bypass
Category: secret-scanning / secret-scanning


## RELATED LINKS

- [](https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#create-a-push-protection-bypass
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/New-GitHubSecretScanningPushProtectionBypass.html)
- [https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#create-a-push-protection-bypass
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/New-GitHubSecretScanningPushProtectionBypass.html]()
{% endraw %}
