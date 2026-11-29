---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationStatusForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: Get-GitHubMigrationStatusForOrg
---
{% raw %}

# Get-GitHubMigrationStatusForOrg

## SYNOPSIS

Get an organization migration status

## SYNTAX

### __AllParameterSets

```
Get-GitHubMigrationStatusForOrg [-Org] <string> [-MigrationId] <long> [-Exclude <string[]>]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMigrationStatusForOrg

## DESCRIPTION

The Get-GitHubMigrationStatusForOrg cmdlet invokes the GET method of the /orgs/{org}/migrations/{migration_id} endpoint (Get an organization migration status)

Fetches the status of a migration.

The 'state' of a migration can be one of the following values:

- 'pending', which means the migration hasn't started yet.
- 'exporting', which means the migration is in progress.
- 'exported', which means the migration finished successfully.
- 'failed', which means the migration failed.

Endpoint: GET /orgs/{org}/migrations/{migration_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMigrationStatusForOrg -Org 'github' -MigrationId 1
```

Invokes GET /orgs/{org}/migrations/{migration_id}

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

Exclude attributes from the API response to improve performance

Query parameter [ exclude ]

Allowed values:
'repositories'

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

OperationId: migrations/get-status-for-org
Category: migrations / orgs
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#get-an-organization-migration-status
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationStatusForOrg.html)
- [https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#get-an-organization-migration-status
https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationStatusForOrg.html]()
{% endraw %}
