---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/New-GitHubMigrationStartForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: New-GitHubMigrationStartForOrg
---
{% raw %}

# New-GitHubMigrationStartForOrg

## SYNOPSIS

Start an organization migration

## SYNTAX

### Default (Default)

```
New-GitHubMigrationStartForOrg [-Org] <string> -Repositories <string[]> [-LockRepositories]
 [-ExcludeMetadata] [-ExcludeGitData] [-ExcludeAttachments] [-ExcludeReleases]
 [-ExcludeOwnerProjects] [-OrgMetadataOnly] [-Exclude <string[]>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

### Body

```
New-GitHubMigrationStartForOrg [-Org] <string> -Body <Object> [-Repositories <string[]>]
 [-LockRepositories] [-ExcludeMetadata] [-ExcludeGitData] [-ExcludeAttachments] [-ExcludeReleases]
 [-ExcludeOwnerProjects] [-OrgMetadataOnly] [-Exclude <string[]>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewMigrationStartForOrg

## DESCRIPTION

The New-GitHubMigrationStartForOrg cmdlet invokes the POST method of the /orgs/{org}/migrations endpoint (Start an organization migration)

Initiates the generation of a migration archive.

Endpoint: POST /orgs/{org}/migrations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubMigrationStartForOrg -Org 'github' -Repositories 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/migrations

### EXAMPLE 2

```powershell
New-GitHubMigrationStartForOrg -Org 'github' -Body @{ repositories = 'value1', 'value2' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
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

### -Exclude

Exclude related items from being returned in the response in order to improve performance of the request.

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

### -ExcludeAttachments

Indicates whether attachments should be excluded from the migration (to reduce migration archive file size).

Body property [ exclude_attachments ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -ExcludeGitData

Indicates whether the repository git data should be excluded from the migration.

Body property [ exclude_git_data ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -ExcludeMetadata

Indicates whether metadata should be excluded and only git source should be included for the migration.

Body property [ exclude_metadata ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -ExcludeOwnerProjects

Indicates whether projects owned by the organization or users should be excluded.
from the migration.

Body property [ exclude_owner_projects ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -ExcludeReleases

Indicates whether releases should be excluded from the migration (to reduce migration archive file size).

Body property [ exclude_releases ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -LockRepositories

Indicates whether repositories should be locked (to prevent manipulation) while migrating data.

Body property [ lock_repositories ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -OrgMetadataOnly

Indicates whether this should only include organization metadata (repositories array should be empty and will ignore other flags).

Body property [ org_metadata_only ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -Repositories

A list of arrays indicating which repositories should be migrated.

Required unless -Body is used

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: migrations/start-for-org
Category: migrations / orgs
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#start-an-organization-migration
https://celerium.github.io/Celerium.GitHub/site/Migrations/New-GitHubMigrationStartForOrg.html)
- [https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#start-an-organization-migration
https://celerium.github.io/Celerium.GitHub/site/Migrations/New-GitHubMigrationStartForOrg.html]()
{% endraw %}
