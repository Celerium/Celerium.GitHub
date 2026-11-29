---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Migrations/Set-GitHubMigrationLfsPreference.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Migrations
PlatyPS schema version: 2024-05-01
title: Set-GitHubMigrationLfsPreference
---
{% raw %}

# Set-GitHubMigrationLfsPreference

## SYNOPSIS

Update Git LFS preference

## SYNTAX

### Default (Default)

```
Set-GitHubMigrationLfsPreference [-Owner] <string> [-Repo] <string> -UseLfs <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubMigrationLfsPreference [-Owner] <string> [-Repo] <string> -Body <Object>
 [-UseLfs <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetMigrationLfsPreference

## DESCRIPTION

The Set-GitHubMigrationLfsPreference cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/import/lfs endpoint (Update Git LFS preference)

You can import repositories from Subversion, Mercurial, and TFS that include files larger than 100MB.
This ability
is powered by Git LFS (https://git-lfs.com).

You can learn more about our LFS feature and working with large files on our help
site (https://docs.github.com/repositories/working-with-files/managing-large-files).
[!WARNING]
Endpoint closing down notice: Due to very low levels of usage and available alternatives, this endpoint is closing down and will no longer be available from 00:00 UTC on April 12, 2024.
For more details and alternatives, see the changelog (https://gh.io/source-imports-api-deprecation).

Endpoint: PATCH /repos/{owner}/{repo}/import/lfs
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubMigrationLfsPreference -Owner 'octocat' -Repo 'Hello-World' -UseLfs 'opt_in' -Body @{ key = 'value' }
```

Invokes PATCH /repos/{owner}/{repo}/import/lfs

### EXAMPLE 2

```powershell
Set-GitHubMigrationLfsPreference -Owner 'octocat' -Repo 'Hello-World' -Body @{ use_lfs = 'opt_in' }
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

### -UseLfs

Whether to store large files during the import.
'opt_in' means large files will be stored using Git LFS.
'opt_out' means large files will be removed during the import.

Required unless -Body is used

Body property [ use_lfs ]

Allowed values:
'opt_in', 'opt_out'

```yaml
Type: System.String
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

OperationId: migrations/set-lfs-preference
Category: migrations / source-imports
Deprecated: this endpoint is deprecated by GitHub


## RELATED LINKS

- [](https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#update-git-lfs-preference
https://celerium.github.io/Celerium.GitHub/site/Migrations/Set-GitHubMigrationLfsPreference.html)
- [https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#update-git-lfs-preference
https://celerium.github.io/Celerium.GitHub/site/Migrations/Set-GitHubMigrationLfsPreference.html]()
{% endraw %}
