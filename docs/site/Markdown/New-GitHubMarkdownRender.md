---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Markdown/New-GitHubMarkdownRender.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Markdown
PlatyPS schema version: 2024-05-01
title: New-GitHubMarkdownRender
---
{% raw %}

# New-GitHubMarkdownRender

## SYNOPSIS

Render a Markdown document

## SYNTAX

### Default (Default)

```
New-GitHubMarkdownRender -Text <string> [-Mode <string>] [-Context <string>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubMarkdownRender -Body <Object> [-Text <string>] [-Mode <string>] [-Context <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewMarkdownRender

## DESCRIPTION

The New-GitHubMarkdownRender cmdlet invokes the POST method of the /markdown endpoint (Render a Markdown document)

Depending on what is rendered in the Markdown, you may need to provide additional token scopes for labels, such as 'issues:read' or 'pull_requests:read'.

Endpoint: POST /markdown
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubMarkdownRender -Text 'Hello **world**' -Body @{ key = 'value' }
```

Invokes POST /markdown

### EXAMPLE 2

```powershell
New-GitHubMarkdownRender -Body @{ text = 'Hello **world**' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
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

### -Context

The repository context to use when creating references in 'gfm' mode.
For example, setting 'context' to 'octo-org/octo-repo' will change the text '#42' into an HTML link to issue 42 in the 'octo-org/octo-repo' repository.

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

### -Mode

The rendering mode.

Default value: markdown

Allowed values:
'markdown', 'gfm'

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

### -Text

The Markdown text to render in HTML.

Required unless -Body is used

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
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

OperationId: markdown/render
Category: markdown / markdown


## RELATED LINKS

- [](https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document
https://celerium.github.io/Celerium.GitHub/site/Markdown/New-GitHubMarkdownRender.html)
- [https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document
https://celerium.github.io/Celerium.GitHub/site/Markdown/New-GitHubMarkdownRender.html]()
{% endraw %}
