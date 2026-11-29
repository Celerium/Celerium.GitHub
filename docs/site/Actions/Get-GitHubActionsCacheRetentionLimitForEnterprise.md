---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheRetentionLimitForEnterprise.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsCacheRetentionLimitForEnterprise
---
{% raw %}

# Get-GitHubActionsCacheRetentionLimitForEnterprise

## SYNOPSIS

Get GitHub Actions cache retention limit for an enterprise

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsCacheRetentionLimitForEnterprise [-Enterprise] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsCacheRetentionLimitForEnterprise

## DESCRIPTION

The Get-GitHubActionsCacheRetentionLimitForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/actions/cache/retention-limit endpoint (Get GitHub Actions cache retention limit for an enterprise)

Gets GitHub Actions cache retention limit for an enterprise.
All organizations and repositories under this
enterprise may not set a higher cache retention limit.

OAuth tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

Endpoint: GET /enterprises/{enterprise}/actions/cache/retention-limit
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /enterprises/{enterprise}/actions/cache/retention-limit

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

OperationId: actions/get-actions-cache-retention-limit-for-enterprise
Category: actions / cache
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheRetentionLimitForEnterprise.html)
- [https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheRetentionLimitForEnterprise.html]()
{% endraw %}
