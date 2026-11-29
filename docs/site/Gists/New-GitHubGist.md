---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Gists/New-GitHubGist.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Gists
PlatyPS schema version: 2024-05-01
title: New-GitHubGist
---
{% raw %}

# New-GitHubGist

## SYNOPSIS

Create a gist

## SYNTAX

### Default (Default)

```
New-GitHubGist -Files <Object> [-Description <string>] [-Public <Object>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubGist -Body <Object> [-Files <Object>] [-Description <string>] [-Public <Object>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewGist

## DESCRIPTION

The New-GitHubGist cmdlet invokes the POST method of the /gists endpoint (Create a gist)

Allows you to add a new gist with one or more files.
[!NOTE]
Don't name your files "gistfile" with a numerical suffix.
This is the format of the automatic naming scheme that Gist uses internally.

Endpoint: POST /gists
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubGist -Files @{ key = 'value' } -Body @{ key = 'value' }
```

Invokes POST /gists

### EXAMPLE 2

```powershell
New-GitHubGist -Body @{ files = @{ key = 'value' } }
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

### -Description

Description of the gist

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

### -Files

Names and content for the files that make up the gist

Required unless -Body is used

```yaml
Type: System.Object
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

### -Public

Flag indicating whether the gist is public

Default value: False

```yaml
Type: System.Object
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

OperationId: gists/create
Category: gists / gists
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#create-a-gist
https://celerium.github.io/Celerium.GitHub/site/Gists/New-GitHubGist.html)
- [https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#create-a-gist
https://celerium.github.io/Celerium.GitHub/site/Gists/New-GitHubGist.html]()
{% endraw %}
