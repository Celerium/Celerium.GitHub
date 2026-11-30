---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Packages
PlatyPS schema version: 2024-05-01
title: Get-GitHubPackageDockerMigrationConflictingPackagesForUser
---
{% raw %}

# Get-GitHubPackageDockerMigrationConflictingPackagesForUser

## SYNOPSIS

Get list of conflicting packages during Docker migration for user

## SYNTAX

### __AllParameterSets

```
Get-GitHubPackageDockerMigrationConflictingPackagesForUser [-Username] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPackageDockerMigrationConflictingPackagesForUser

## DESCRIPTION

The Get-GitHubPackageDockerMigrationConflictingPackagesForUser cmdlet invokes the GET method of the /users/{username}/docker/conflicts endpoint (Get list of conflicting packages during Docker migration for user)

Lists all packages that are in a specific user's namespace, that the requesting user has access to, and that encountered a conflict during Docker migration.

OAuth app tokens and personal access tokens (classic) need the 'read:packages' scope to use this endpoint.

Endpoint: GET /users/{username}/docker/conflicts
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubPackageDockerMigrationConflictingPackagesForUser -Username 'octocat'
```

Invokes GET /users/{username}/docker/conflicts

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

### -Username

The handle for the GitHub user account.

Path parameter [ username ]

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: packages/list-docker-migration-conflicting-packages-for-user
Category: packages / packages
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-user
https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForUser.html)
- [https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-user
https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForUser.html]()
{% endraw %}
