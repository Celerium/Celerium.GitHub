---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionRestrictionsForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Interactions
PlatyPS schema version: 2024-05-01
title: Get-GitHubInteractionRestrictionsForAuthenticatedUser
---
{% raw %}

# Get-GitHubInteractionRestrictionsForAuthenticatedUser

## SYNOPSIS

Get interaction restrictions for your public repositories

## SYNTAX

### __AllParameterSets

```
Get-GitHubInteractionRestrictionsForAuthenticatedUser [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHInteractionRestrictionsForAuthenticatedUser

## DESCRIPTION

The Get-GitHubInteractionRestrictionsForAuthenticatedUser cmdlet invokes the GET method of the /user/interaction-limits endpoint (Get interaction restrictions for your public repositories)

Shows which type of GitHub user can interact with your public repositories and when the restriction expires.

Endpoint: GET /user/interaction-limits
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubInteractionRestrictionsForAuthenticatedUser
```

Invokes GET /user/interaction-limits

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

OperationId: interactions/get-restrictions-for-authenticated-user
Category: interactions / user
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#get-interaction-restrictions-for-your-public-repositories
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionRestrictionsForAuthenticatedUser.html)
- [https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#get-interaction-restrictions-for-your-public-repositories
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionRestrictionsForAuthenticatedUser.html]()
{% endraw %}
