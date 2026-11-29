---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationDownloadArchiveForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: Get-GitHubMigrationDownloadArchiveForOrg
---
{% raw %}

# Get-GitHubMigrationDownloadArchiveForOrg

## SYNOPSIS

Download an organization migration archive

## SYNTAX

### __AllParameterSets

```
Get-GitHubMigrationDownloadArchiveForOrg [-Org] <string> [-MigrationId] <long> [-OutFile <string>]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMigrationDownloadArchiveForOrg

## DESCRIPTION

The Get-GitHubMigrationDownloadArchiveForOrg cmdlet invokes the GET method of the /orgs/{org}/migrations/{migration_id}/archive endpoint (Download an organization migration archive)

Fetches the URL to a migration archive.

Endpoint: GET /orgs/{org}/migrations/{migration_id}/archive
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMigrationDownloadArchiveForOrg -Org 'github' -MigrationId 1
```

Invokes GET /orgs/{org}/migrations/{migration_id}/archive

### EXAMPLE 2

```powershell
Get-GitHubMigrationDownloadArchiveForOrg -Org 'github' -MigrationId 1 -OutFile '.\download.bin'
```

Saves the downloaded content to a file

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

### -MigrationId

The unique identifier of the migration.

Path parameter [ migration_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

### -OutFile

The path of the file the downloaded content is saved to.
A file info object is returned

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

### System.String

{{ Fill in the Description }}

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: migrations/download-archive-for-org
Category: migrations / orgs
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#download-an-organization-migration-archive
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationDownloadArchiveForOrg.html)
- [https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#download-an-organization-migration-archive
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationDownloadArchiveForOrg.html]()
{% endraw %}
