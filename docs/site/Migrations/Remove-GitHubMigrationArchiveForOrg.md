---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationArchiveForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: Remove-GitHubMigrationArchiveForOrg
---
{% raw %}

# Remove-GitHubMigrationArchiveForOrg

## SYNOPSIS

Delete an organization migration archive

## SYNTAX

### __AllParameterSets

```
Remove-GitHubMigrationArchiveForOrg [-Org] <string> [-MigrationId] <long> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveMigrationArchiveForOrg

## DESCRIPTION

The Remove-GitHubMigrationArchiveForOrg cmdlet invokes the DELETE method of the /orgs/{org}/migrations/{migration_id}/archive endpoint (Delete an organization migration archive)

Deletes a previous migration archive.
Migration archives are automatically deleted after seven days.

Endpoint: DELETE /orgs/{org}/migrations/{migration_id}/archive
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubMigrationArchiveForOrg -Org 'github' -MigrationId 1
```

Invokes DELETE /orgs/{org}/migrations/{migration_id}/archive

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

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

OperationId: migrations/delete-archive-for-org
Category: migrations / orgs
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#delete-an-organization-migration-archive
https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationArchiveForOrg.html)
- [https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#delete-an-organization-migration-archive
https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationArchiveForOrg.html]()
{% endraw %}
