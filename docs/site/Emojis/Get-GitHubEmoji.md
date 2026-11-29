---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Emojis/Get-GitHubEmoji.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Emojis
PlatyPS schema version: 2024-05-01
title: Get-GitHubEmoji
---
{% raw %}

# Get-GitHubEmoji

## SYNOPSIS

Get emojis

## SYNTAX

### __AllParameterSets

```
Get-GitHubEmoji [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHEmoji

## DESCRIPTION

The Get-GitHubEmoji cmdlet invokes the GET method of the /emojis endpoint (Get emojis)

Lists all the emojis available to use on GitHub.

Endpoint: GET /emojis
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubEmoji
```

Invokes GET /emojis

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

OperationId: emojis/get
Category: emojis / emojis


## RELATED LINKS

- [](https://docs.github.com/rest/emojis/emojis?apiVersion=2026-03-10#get-emojis
https://celerium.github.io/Celerium.GitHub/site/Emojis/Get-GitHubEmoji.html)
- [https://docs.github.com/rest/emojis/emojis?apiVersion=2026-03-10#get-emojis
https://celerium.github.io/Celerium.GitHub/site/Emojis/Get-GitHubEmoji.html]()
{% endraw %}
