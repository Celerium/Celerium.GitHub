---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningAlert.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecretScanning
PlatyPS schema version: 2024-05-01
title: Get-GitHubSecretScanningAlert
---
{% raw %}

# Get-GitHubSecretScanningAlert

## SYNOPSIS

Get a secret scanning alert

## SYNTAX

### __AllParameterSets

```
Get-GitHubSecretScanningAlert [-Owner] <string> [-Repo] <string> [-AlertNumber] <long> [-HideSecret]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSecretScanningAlert

## DESCRIPTION

The Get-GitHubSecretScanningAlert cmdlet invokes the GET method of the /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number} endpoint (Get a secret scanning alert)

Gets a single secret scanning alert detected in an eligible repository.

The authenticated user must be an administrator for the repository or for the organization that owns the repository to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' or 'security_events' scope to use this endpoint.
If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

Endpoint: GET /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubSecretScanningAlert -Owner 'octocat' -Repo 'Hello-World' -AlertNumber 1
```

Invokes GET /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}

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

### -AlertNumber

The number that identifies an alert.
You can find this at the end of the URL for a code scanning alert within GitHub, and in the 'number' field in the response from the 'GET /repos/{owner}/{repo}/code-scanning/alerts' operation.

Path parameter [ alert_number ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -HideSecret

A boolean value representing whether or not to hide literal secrets in the results.

Query parameter [ hide_secret ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: secret-scanning/get-alert
Category: secret-scanning / secret-scanning


## RELATED LINKS

- [](https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-a-secret-scanning-alert
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningAlert.html)
- [https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-a-secret-scanning-alert
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningAlert.html]()
{% endraw %}
