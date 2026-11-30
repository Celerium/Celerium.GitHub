---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryRelease.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Releases
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryRelease
---
{% raw %}

# Get-GitHubRepositoryRelease

## SYNOPSIS

Get a release

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryRelease [-Owner] <string> [-Repo] <string> [-ReleaseId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryRelease

## DESCRIPTION

The Get-GitHubRepositoryRelease cmdlet invokes the GET method of the /repos/{owner}/{repo}/releases/{release_id} endpoint (Get a release)

Gets a public release with the specified release ID.
[!NOTE]
This returns an 'upload_url' key corresponding to the endpoint for uploading release assets.
This key is a hypermedia resource.
For more information, see "Getting started with the REST API (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#hypermedia)."

Endpoint: GET /repos/{owner}/{repo}/releases/{release_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryRelease -Owner 'octocat' -Repo 'Hello-World' -ReleaseId 1
```

Invokes GET /repos/{owner}/{repo}/releases/{release_id}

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

### -ReleaseId

The unique identifier of the release.

Path parameter [ release_id ]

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

OperationId: repos/get-release
Category: releases / releases


## RELATED LINKS

- [](https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release
https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryRelease.html)
- [https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release
https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryRelease.html]()
{% endraw %}
