---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationLargeFiles.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: Get-GitHubMigrationLargeFiles
---
{% raw %}

# Get-GitHubMigrationLargeFiles

## SYNOPSIS

Get large files

## SYNTAX

### __AllParameterSets

```
Get-GitHubMigrationLargeFiles [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMigrationLargeFiles

## DESCRIPTION

The Get-GitHubMigrationLargeFiles cmdlet invokes the GET method of the /repos/{owner}/{repo}/import/large_files endpoint (Get large files)

List files larger than 100MB found during the import
[!WARNING]
Endpoint closing down notice: Due to very low levels of usage and available alternatives, this endpoint is closing down and will no longer be available from 00:00 UTC on April 12, 2024.
For more details and alternatives, see the changelog (https://gh.io/source-imports-api-deprecation).

Endpoint: GET /repos/{owner}/{repo}/import/large_files
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMigrationLargeFiles -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/import/large_files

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

OperationId: migrations/get-large-files
Category: migrations / source-imports
Deprecated: this endpoint is deprecated by GitHub


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-large-files
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationLargeFiles.html)
- [https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-large-files
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationLargeFiles.html]()
{% endraw %}
