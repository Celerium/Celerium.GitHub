---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceOrgPublicKey.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodespaceOrgPublicKey
---
{% raw %}

# Get-GitHubCodespaceOrgPublicKey

## SYNOPSIS

Get an organization public key

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodespaceOrgPublicKey [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodespaceOrgPublicKey

## DESCRIPTION

The Get-GitHubCodespaceOrgPublicKey cmdlet invokes the GET method of the /orgs/{org}/codespaces/secrets/public-key endpoint (Get an organization public key)

Gets a public key for an organization, which is required in order to encrypt secrets.
You need to encrypt the value of a secret before you can create or update secrets.
OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/codespaces/secrets/public-key
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodespaceOrgPublicKey -Org 'github'
```

Invokes GET /orgs/{org}/codespaces/secrets/public-key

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

OperationId: codespaces/get-org-public-key
Category: codespaces / organization-secrets
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#get-an-organization-public-key
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceOrgPublicKey.html)
- [https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#get-an-organization-public-key
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceOrgPublicKey.html]()
{% endraw %}
