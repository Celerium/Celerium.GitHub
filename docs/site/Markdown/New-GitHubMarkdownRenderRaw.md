---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Markdown/New-GitHubMarkdownRenderRaw.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Markdown
PlatyPS schema version: 2024-05-01
title: New-GitHubMarkdownRenderRaw
---
{% raw %}

# New-GitHubMarkdownRenderRaw

## SYNOPSIS

Render a Markdown document in raw mode

## SYNTAX

### __AllParameterSets

```
New-GitHubMarkdownRenderRaw [-Body <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewMarkdownRenderRaw

## DESCRIPTION

The New-GitHubMarkdownRenderRaw cmdlet invokes the POST method of the /markdown/raw endpoint (Render a Markdown document in raw mode)

You must send Markdown as plain text (using a 'Content-Type' header of 'text/plain' or 'text/x-markdown') to this endpoint, rather than using JSON format.
In raw mode, GitHub Flavored Markdown (https://github.github.com/gfm/) is not supported and Markdown will be rendered in plain format like a README.md file.
Markdown content must be 400 KB or less.

Endpoint: POST /markdown/raw
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubMarkdownRenderRaw
```

Invokes POST /markdown/raw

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

The request body as text (text/plain)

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

OperationId: markdown/render-raw
Category: markdown / markdown


## RELATED LINKS

- [](https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document-in-raw-mode
https://celerium.github.io/Celerium.GitHub/site/Markdown/New-GitHubMarkdownRenderRaw.html)
- [https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document-in-raw-mode
https://celerium.github.io/Celerium.GitHub/site/Markdown/New-GitHubMarkdownRenderRaw.html]()
{% endraw %}
