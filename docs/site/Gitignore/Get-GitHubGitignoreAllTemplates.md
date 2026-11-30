---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Gitignore/Get-GitHubGitignoreAllTemplates.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Gitignore
PlatyPS schema version: 2024-05-01
title: Get-GitHubGitignoreAllTemplates
---
{% raw %}

# Get-GitHubGitignoreAllTemplates

## SYNOPSIS

Get all gitignore templates

## SYNTAX

### __AllParameterSets

```
Get-GitHubGitignoreAllTemplates [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHGitignoreAllTemplates

## DESCRIPTION

The Get-GitHubGitignoreAllTemplates cmdlet invokes the GET method of the /gitignore/templates endpoint (Get all gitignore templates)

List all templates available to pass as an option when creating a repository (https://docs.github.com/rest/repos/repos#create-a-repository-for-the-authenticated-user).

Endpoint: GET /gitignore/templates
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubGitignoreAllTemplates
```

Invokes GET /gitignore/templates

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

OperationId: gitignore/get-all-templates
Category: gitignore / gitignore


## RELATED LINKS

- [](https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-all-gitignore-templates
https://celerium.github.io/Celerium.GitHub/site/Gitignore/Get-GitHubGitignoreAllTemplates.html)
- [https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-all-gitignore-templates
https://celerium.github.io/Celerium.GitHub/site/Gitignore/Get-GitHubGitignoreAllTemplates.html]()
{% endraw %}
