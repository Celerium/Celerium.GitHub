---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningScanHistory.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecretScanning
PlatyPS schema version: 2024-05-01
title: Get-GitHubSecretScanningScanHistory
---
{% raw %}

# Get-GitHubSecretScanningScanHistory

## SYNOPSIS

Get secret scanning scan history for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubSecretScanningScanHistory [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSecretScanningScanHistory

## DESCRIPTION

The Get-GitHubSecretScanningScanHistory cmdlet invokes the GET method of the /repos/{owner}/{repo}/secret-scanning/scan-history endpoint (Get secret scanning scan history for a repository)

Lists the latest default incremental and backfill scans by type for a repository.
[!NOTE]
This endpoint requires GitHub Advanced Security (https://docs.github.com/get-started/learning-about-github/about-github-advanced-security).

OAuth app tokens and personal access tokens (classic) need the 'repo' or 'security_events' scope to use this endpoint.
If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

Endpoint: GET /repos/{owner}/{repo}/secret-scanning/scan-history
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubSecretScanningScanHistory -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/secret-scanning/scan-history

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

OperationId: secret-scanning/get-scan-history
Category: secret-scanning / secret-scanning


## RELATED LINKS

- [](https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-secret-scanning-scan-history-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningScanHistory.html)
- [https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-secret-scanning-scan-history-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningScanHistory.html]()
{% endraw %}
