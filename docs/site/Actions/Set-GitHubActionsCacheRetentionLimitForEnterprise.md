---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsCacheRetentionLimitForEnterprise.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Set-GitHubActionsCacheRetentionLimitForEnterprise
---
{% raw %}

# Set-GitHubActionsCacheRetentionLimitForEnterprise

## SYNOPSIS

Set GitHub Actions cache retention limit for an enterprise

## SYNTAX

### __AllParameterSets

```
Set-GitHubActionsCacheRetentionLimitForEnterprise [-Enterprise] <string>
 [-MaxCacheRetentionDays <long>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActionsCacheRetentionLimitForEnterprise

## DESCRIPTION

The Set-GitHubActionsCacheRetentionLimitForEnterprise cmdlet invokes the PUT method of the /enterprises/{enterprise}/actions/cache/retention-limit endpoint (Set GitHub Actions cache retention limit for an enterprise)

Sets GitHub Actions cache retention limit for an enterprise.
All organizations and repositories under this
enterprise may not set a higher cache retention limit.

OAuth tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

Endpoint: PUT /enterprises/{enterprise}/actions/cache/retention-limit
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes PUT /enterprises/{enterprise}/actions/cache/retention-limit

### EXAMPLE 2

```powershell
' -Body @{ max_cache_retention_days = 80 }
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

### -MaxCacheRetentionDays

For repositories & organizations in an enterprise, the maximum duration, in days, for which caches in a repository may be retained.

Body property [ max_cache_retention_days ]

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: actions/set-actions-cache-retention-limit-for-enterprise
Category: actions / cache
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsCacheRetentionLimitForEnterprise.html)
- [https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsCacheRetentionLimitForEnterprise.html]()
{% endraw %}
