---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionRestrictionsForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Interactions
PlatyPS schema version: 2024-05-01
title: Get-GitHubInteractionRestrictionsForOrg
---
{% raw %}

# Get-GitHubInteractionRestrictionsForOrg

## SYNOPSIS

Get interaction restrictions for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubInteractionRestrictionsForOrg [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHInteractionRestrictionsForOrg

## DESCRIPTION

The Get-GitHubInteractionRestrictionsForOrg cmdlet invokes the GET method of the /orgs/{org}/interaction-limits endpoint (Get interaction restrictions for an organization)

Shows which type of GitHub user can interact with this organization and when the restriction expires.
If there is no restrictions, you will see an empty response.

Endpoint: GET /orgs/{org}/interaction-limits
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubInteractionRestrictionsForOrg -Org 'github'
```

Invokes GET /orgs/{org}/interaction-limits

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

OperationId: interactions/get-restrictions-for-org
Category: interactions / orgs


## RELATED LINKS

- [](https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-interaction-restrictions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionRestrictionsForOrg.html)
- [https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-interaction-restrictions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionRestrictionsForOrg.html]()
{% endraw %}
