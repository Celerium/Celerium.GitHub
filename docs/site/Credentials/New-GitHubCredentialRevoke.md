---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Credentials/New-GitHubCredentialRevoke.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Credentials
PlatyPS schema version: 2024-05-01
title: New-GitHubCredentialRevoke
---
{% raw %}

# New-GitHubCredentialRevoke

## SYNOPSIS

Revoke a list of credentials

## SYNTAX

### Default (Default)

```
New-GitHubCredentialRevoke -Credentials <string[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubCredentialRevoke -Body <Object> [-Credentials <string[]>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCredentialRevoke

## DESCRIPTION

The New-GitHubCredentialRevoke cmdlet invokes the POST method of the /credentials/revoke endpoint (Revoke a list of credentials)

Submit a list of credentials to be revoked.
This endpoint is intended to revoke credentials the caller does not own and may have found exposed on GitHub.com or elsewhere.
It can also be used for credentials associated with an old user account that you no longer have access to.
Credential owners will be notified of the revocation.

This endpoint currently accepts the following credential types:
- Personal access tokens (classic) ('ghp_')
- Fine-grained personal access tokens ('github_pat_')
- OAuth app access tokens ('gho_')
- User-to-server tokens from GitHub Apps ('ghu_')
- Refresh tokens from GitHub Apps ('ghr_')

Revoked credentials may impact users on GitHub Free, Pro, & Team and GitHub Enterprise Cloud, and GitHub Enterprise Cloud with Enterprise Managed Users.
GitHub cannot reactivate any credentials that have been revoked; new credentials will need to be generated.

To prevent abuse, this API is limited to only 60 unauthenticated requests per hour and a max of 1000 tokens per API request.
[!NOTE]
Any authenticated requests will return a 403.

Endpoint: POST /credentials/revoke
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCredentialRevoke -Credentials 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes POST /credentials/revoke

### EXAMPLE 2

```powershell
New-GitHubCredentialRevoke -Body @{ credentials = 'value1', 'value2' }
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

### -Credentials

A list of credentials to be revoked, up to 1000 per request.

Required unless -Body is used

```yaml
Type: System.String[]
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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: credentials/revoke
Category: credentials / revoke
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/credentials/revoke?apiVersion=2026-03-10#revoke-a-list-of-credentials
https://celerium.github.io/Celerium.GitHub/site/Credentials/New-GitHubCredentialRevoke.html)
- [https://docs.github.com/rest/credentials/revoke?apiVersion=2026-03-10#revoke-a-list-of-credentials
https://celerium.github.io/Celerium.GitHub/site/Credentials/New-GitHubCredentialRevoke.html]()
{% endraw %}
