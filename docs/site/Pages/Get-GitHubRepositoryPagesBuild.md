---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesBuild.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pages
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryPagesBuild
---
{% raw %}

# Get-GitHubRepositoryPagesBuild

## SYNOPSIS

Get GitHub Pages build

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryPagesBuild [-Owner] <string> [-Repo] <string> [-BuildId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryPagesBuild

## DESCRIPTION

The Get-GitHubRepositoryPagesBuild cmdlet invokes the GET method of the /repos/{owner}/{repo}/pages/builds/{build_id} endpoint (Get GitHub Pages build)

Gets information about a GitHub Pages build.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/pages/builds/{build_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryPagesBuild -Owner 'octocat' -Repo 'Hello-World' -BuildId 1
```

Invokes GET /repos/{owner}/{repo}/pages/builds/{build_id}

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

### -BuildId

The build_id value of the request

Path parameter [ build_id ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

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

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/get-pages-build
Category: pages / pages


## RELATED LINKS

- [](https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-apiname-pages-build
https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesBuild.html)
- [https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-apiname-pages-build
https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesBuild.html]()
{% endraw %}
