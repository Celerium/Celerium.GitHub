---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaAllVersions.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Meta
PlatyPS schema version: 2024-05-01
title: Get-GitHubMetaAllVersions
---
{% raw %}

# Get-GitHubMetaAllVersions

## SYNOPSIS

Get all API versions

## SYNTAX

### __AllParameterSets

```
Get-GitHubMetaAllVersions [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMetaAllVersions

## DESCRIPTION

The Get-GitHubMetaAllVersions cmdlet invokes the GET method of the /versions endpoint (Get all API versions)

Get all supported GitHub API versions.

Endpoint: GET /versions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMetaAllVersions
```

Invokes GET /versions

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

OperationId: meta/get-all-versions
Category: meta / meta


## RELATED LINKS

- [](https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-all-api-versions
https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaAllVersions.html)
- [https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-all-api-versions
https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaAllVersions.html]()
{% endraw %}
