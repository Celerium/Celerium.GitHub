---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespacePublicKeyForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodespacePublicKeyForAuthenticatedUser
---
{% raw %}

# Get-GitHubCodespacePublicKeyForAuthenticatedUser

## SYNOPSIS

Get public key for the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodespacePublicKeyForAuthenticatedUser [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodespacePublicKeyForAuthenticatedUser

## DESCRIPTION

The Get-GitHubCodespacePublicKeyForAuthenticatedUser cmdlet invokes the GET method of the /user/codespaces/secrets/public-key endpoint (Get public key for the authenticated user)

Gets your public key, which you need to encrypt secrets.
You need to encrypt a secret before you can create or update secrets.

The authenticated user must have Codespaces access to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'codespace' or 'codespace:secrets' scope to use this endpoint.

Endpoint: GET /user/codespaces/secrets/public-key
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodespacePublicKeyForAuthenticatedUser
```

Invokes GET /user/codespaces/secrets/public-key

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

OperationId: codespaces/get-public-key-for-authenticated-user
Category: codespaces / secrets
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#get-public-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespacePublicKeyForAuthenticatedUser.html)
- [https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#get-public-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespacePublicKeyForAuthenticatedUser.html]()
{% endraw %}
