---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaOctocat.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Meta
PlatyPS schema version: 2024-05-01
title: Get-GitHubMetaOctocat
---
{% raw %}

# Get-GitHubMetaOctocat

## SYNOPSIS

Get Octocat

## SYNTAX

### __AllParameterSets

```
Get-GitHubMetaOctocat [-S <string>] [-OutFile <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMetaOctocat

## DESCRIPTION

The Get-GitHubMetaOctocat cmdlet invokes the GET method of the /octocat endpoint (Get Octocat)

Get the octocat as ASCII art

Endpoint: GET /octocat
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMetaOctocat
```

Invokes GET /octocat

### EXAMPLE 2

```powershell
Get-GitHubMetaOctocat -OutFile '.\download.bin'
```

Saves the downloaded content to a file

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

### -OutFile

The path of the file the downloaded content is saved to.
A file info object is returned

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

### -S

The words to show in Octocat's speech bubble

Query parameter [ s ]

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

OperationId: meta/get-octocat
Category: meta / meta


## RELATED LINKS

- [](https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-octocat
https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaOctocat.html)
- [https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-octocat
https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaOctocat.html]()
{% endraw %}
