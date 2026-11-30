---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Gitignore/Get-GitHubGitignoreTemplate.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Gitignore
PlatyPS schema version: 2024-05-01
title: Get-GitHubGitignoreTemplate
---
{% raw %}

# Get-GitHubGitignoreTemplate

## SYNOPSIS

Get a gitignore template

## SYNTAX

### __AllParameterSets

```
Get-GitHubGitignoreTemplate [-Name] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHGitignoreTemplate

## DESCRIPTION

The Get-GitHubGitignoreTemplate cmdlet invokes the GET method of the /gitignore/templates/{name} endpoint (Get a gitignore template)

Get the content of a gitignore template.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github.raw+json': Returns the raw .gitignore contents.

Endpoint: GET /gitignore/templates/{name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /gitignore/templates/{name}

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

### -Name

The name value of the request

Path parameter [ name ]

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

OperationId: gitignore/get-template
Category: gitignore / gitignore


## RELATED LINKS

- [](https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-a-gitignore-template
https://celerium.github.io/Celerium.GitHub/site/Gitignore/Get-GitHubGitignoreTemplate.html)
- [https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-a-gitignore-template
https://celerium.github.io/Celerium.GitHub/site/Gitignore/Get-GitHubGitignoreTemplate.html]()
{% endraw %}
