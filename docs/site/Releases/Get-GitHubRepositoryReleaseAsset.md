---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryReleaseAsset.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Releases
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryReleaseAsset
---
{% raw %}

# Get-GitHubRepositoryReleaseAsset

## SYNOPSIS

Get a release asset

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryReleaseAsset [-Owner] <string> [-Repo] <string> [-AssetId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryReleaseAsset

## DESCRIPTION

The Get-GitHubRepositoryReleaseAsset cmdlet invokes the GET method of the /repos/{owner}/{repo}/releases/assets/{asset_id} endpoint (Get a release asset)

To download the asset's binary content:

- If within a browser, fetch the location specified in the 'browser_download_url' key provided in the response.
- Alternatively, set the 'Accept' header of the request to
'application/octet-stream' (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types).
The API will either redirect the client to the location, or stream it directly if possible.
API clients should handle both a '200' or '302' response.

Endpoint: GET /repos/{owner}/{repo}/releases/assets/{asset_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryReleaseAsset -Owner 'octocat' -Repo 'Hello-World' -AssetId 1
```

Invokes GET /repos/{owner}/{repo}/releases/assets/{asset_id}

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

### -AssetId

The unique identifier of the asset.

Path parameter [ asset_id ]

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

OperationId: repos/get-release-asset
Category: releases / assets


## RELATED LINKS

- [](https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#get-a-release-asset
https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryReleaseAsset.html)
- [https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#get-a-release-asset
https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryReleaseAsset.html]()
{% endraw %}
