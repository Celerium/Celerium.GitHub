---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Gists/New-GitHubGistComment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Gists
PlatyPS schema version: 2024-05-01
title: New-GitHubGistComment
---
{% raw %}

# New-GitHubGistComment

## SYNOPSIS

Create a gist comment

## SYNTAX

### Default (Default)

```
New-GitHubGistComment [-GistId] <string> -BodyText <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubGistComment [-GistId] <string> -Body <Object> [-BodyText <string>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewGistComment

## DESCRIPTION

The New-GitHubGistComment cmdlet invokes the POST method of the /gists/{gist_id}/comments endpoint (Create a gist comment)

Creates a comment on a gist.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github.raw+json': Returns the raw markdown.
This is the default if you do not pass any specific media type.

Endpoint: POST /gists/{gist_id}/comments
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -BodyText 'This is a comment to a gist' -Body @{ key = 'value' }
```

Invokes POST /gists/{gist_id}/comments

### EXAMPLE 2

```powershell
' -Body @{ body = 'This is a comment to a gist' }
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

### -BodyText

The comment text.

Required unless -Body is used

Body property [ body ]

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

### -GistId

The unique identifier of the gist.

Path parameter [ gist_id ]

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

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: gists/create-comment
Category: gists / comments
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#create-a-gist-comment
https://celerium.github.io/Celerium.GitHub/site/Gists/New-GitHubGistComment.html)
- [https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#create-a-gist-comment
https://celerium.github.io/Celerium.GitHub/site/Gists/New-GitHubGistComment.html]()
{% endraw %}
