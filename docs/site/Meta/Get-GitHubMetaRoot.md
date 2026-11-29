---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaRoot.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Meta
PlatyPS schema version: 2024-05-01
title: Get-GitHubMetaRoot
---
{% raw %}

# Get-GitHubMetaRoot

## SYNOPSIS

GitHub API Root

## SYNTAX

### __AllParameterSets

```
Get-GitHubMetaRoot [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMetaRoot

## DESCRIPTION

The Get-GitHubMetaRoot cmdlet invokes the GET method of the / endpoint (GitHub API Root)

Get Hypermedia links to resources accessible in GitHub's REST API

Endpoint: GET /
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMetaRoot
```

Invokes GET /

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

OperationId: meta/root
Category: meta / meta


## RELATED LINKS

- [](https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#github-api-root
https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaRoot.html)
- [https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#github-api-root
https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaRoot.html]()
{% endraw %}
