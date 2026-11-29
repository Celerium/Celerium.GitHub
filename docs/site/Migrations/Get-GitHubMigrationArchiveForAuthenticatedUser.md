---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationArchiveForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: Get-GitHubMigrationArchiveForAuthenticatedUser
---
{% raw %}

# Get-GitHubMigrationArchiveForAuthenticatedUser

## SYNOPSIS

Download a user migration archive

## SYNTAX

### __AllParameterSets

```
Get-GitHubMigrationArchiveForAuthenticatedUser [-MigrationId] <long> [-OutFile <string>]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMigrationArchiveForAuthenticatedUser

## DESCRIPTION

The Get-GitHubMigrationArchiveForAuthenticatedUser cmdlet invokes the GET method of the /user/migrations/{migration_id}/archive endpoint (Download a user migration archive)

Fetches the URL to download the migration archive as a 'tar.gz' file.
Depending on the resources your repository uses, the migration archive can contain JSON files with data for these objects:

- attachments
- bases
- commit\_comments
- issue\_comments
- issue\_events
- issues
- milestones
- organizations
- projects
- protected\_branches
- pull\_request\_reviews
- pull\_requests
- releases
- repositories
- review\_comments
- schema
- users

The archive will also contain an 'attachments' directory that includes all attachment files uploaded to GitHub.com and a 'repositories' directory that contains the repository's Git data.

Endpoint: GET /user/migrations/{migration_id}/archive
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMigrationArchiveForAuthenticatedUser -MigrationId 1
```

Invokes GET /user/migrations/{migration_id}/archive

### EXAMPLE 2

```powershell
Get-GitHubMigrationArchiveForAuthenticatedUser -MigrationId 1 -OutFile '.\download.bin'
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: migrations/get-archive-for-authenticated-user
Category: migrations / users
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#download-a-user-migration-archive
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationArchiveForAuthenticatedUser.html)
- [https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#download-a-user-migration-archive
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationArchiveForAuthenticatedUser.html]()
{% endraw %}
