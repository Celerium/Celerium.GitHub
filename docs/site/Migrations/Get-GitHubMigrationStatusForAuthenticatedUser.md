---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationStatusForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: Get-GitHubMigrationStatusForAuthenticatedUser
---
{% raw %}

# Get-GitHubMigrationStatusForAuthenticatedUser

## SYNOPSIS

Get a user migration status

## SYNTAX

### __AllParameterSets

```
Get-GitHubMigrationStatusForAuthenticatedUser [-MigrationId] <long> [-Exclude <string[]>]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMigrationStatusForAuthenticatedUser

## DESCRIPTION

The Get-GitHubMigrationStatusForAuthenticatedUser cmdlet invokes the GET method of the /user/migrations/{migration_id} endpoint (Get a user migration status)

Fetches a single user migration.
The response includes the 'state' of the migration, which can be one of the following values:

- 'pending' - the migration hasn't started yet.
- 'exporting' - the migration is in progress.
- 'exported' - the migration finished successfully.
- 'failed' - the migration failed.

Once the migration has been 'exported' you can download the migration archive (https://docs.github.com/rest/migrations/users#download-a-user-migration-archive).

Endpoint: GET /user/migrations/{migration_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMigrationStatusForAuthenticatedUser -MigrationId 1
```

Invokes GET /user/migrations/{migration_id}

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

### -Exclude

The exclude value of the request

Query parameter [ exclude ]

```yaml
Type: System.String[]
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

OperationId: migrations/get-status-for-authenticated-user
Category: migrations / users
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#get-a-user-migration-status
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationStatusForAuthenticatedUser.html)
- [https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#get-a-user-migration-status
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationStatusForAuthenticatedUser.html]()
{% endraw %}
