---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryLatestRelease.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Releases
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryLatestRelease
---
{% raw %}

# Get-GitHubRepositoryLatestRelease

## SYNOPSIS

Get the latest release

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryLatestRelease [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryLatestRelease

## DESCRIPTION

The Get-GitHubRepositoryLatestRelease cmdlet invokes the GET method of the /repos/{owner}/{repo}/releases/latest endpoint (Get the latest release)

View the latest published full release for the repository.

The latest release is the most recent non-prerelease, non-draft release, sorted by the 'created_at' attribute.
The 'created_at' attribute is the date of the commit used for the release, and not the date when the release was drafted or published.

Endpoint: GET /repos/{owner}/{repo}/releases/latest
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryLatestRelease -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/releases/latest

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/get-latest-release
Category: releases / releases


## RELATED LINKS

- [](https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-the-latest-release
https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryLatestRelease.html)
- [https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-the-latest-release
https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryLatestRelease.html]()
{% endraw %}
