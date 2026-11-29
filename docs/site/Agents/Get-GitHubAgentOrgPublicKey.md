---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Agents/Get-GitHubAgentOrgPublicKey.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Agents
PlatyPS schema version: 2024-05-01
title: Get-GitHubAgentOrgPublicKey
---
{% raw %}

# Get-GitHubAgentOrgPublicKey

## SYNOPSIS

Get an organization public key

## SYNTAX

### __AllParameterSets

```
Get-GitHubAgentOrgPublicKey [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAgentOrgPublicKey

## DESCRIPTION

The Get-GitHubAgentOrgPublicKey cmdlet invokes the GET method of the /orgs/{org}/agents/secrets/public-key endpoint (Get an organization public key)

Gets your public key, which you need to encrypt secrets.
You need to
encrypt a secret before you can create or update secrets.

Authenticated users must have collaborator access to a repository to create, update, or read secrets.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.
If the repository is private, the 'repo' scope is also required.

Endpoint: GET /orgs/{org}/agents/secrets/public-key
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAgentOrgPublicKey -Org 'github'
```

Invokes GET /orgs/{org}/agents/secrets/public-key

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

OperationId: agents/get-org-public-key
Category: agents / secrets


## RELATED LINKS

- [](https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-an-organization-public-key
https://celerium.github.io/Celerium.GitHub/site/Agents/Get-GitHubAgentOrgPublicKey.html)
- [https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-an-organization-public-key
https://celerium.github.io/Celerium.GitHub/site/Agents/Get-GitHubAgentOrgPublicKey.html]()
{% endraw %}
