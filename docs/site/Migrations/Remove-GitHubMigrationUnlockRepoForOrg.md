---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationUnlockRepoForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: Remove-GitHubMigrationUnlockRepoForOrg
---
{% raw %}

# Remove-GitHubMigrationUnlockRepoForOrg

## SYNOPSIS

Unlock an organization repository

## SYNTAX

### __AllParameterSets

```
Remove-GitHubMigrationUnlockRepoForOrg [-Org] <string> [-MigrationId] <long> [-RepoName] <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveMigrationUnlockRepoForOrg

## DESCRIPTION

The Remove-GitHubMigrationUnlockRepoForOrg cmdlet invokes the DELETE method of the /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock endpoint (Unlock an organization repository)

Unlocks a repository that was locked for migration.
You should unlock each migrated repository and delete them (https://docs.github.com/rest/repos/repos#delete-a-repository) when the migration is complete and you no longer need the source data.

Endpoint: DELETE /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes DELETE /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock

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

### -RepoName

repo_name parameter

Path parameter [ repo_name ]

```yaml
Type: System.String
DefaultValue: ''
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

OperationId: migrations/unlock-repo-for-org
Category: migrations / orgs
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#unlock-an-organization-repository
https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationUnlockRepoForOrg.html)
- [https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#unlock-an-organization-repository
https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationUnlockRepoForOrg.html]()
{% endraw %}
