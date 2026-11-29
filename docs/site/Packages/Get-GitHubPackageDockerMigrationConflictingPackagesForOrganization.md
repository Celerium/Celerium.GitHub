---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Packages
PlatyPS schema version: 2024-05-01
title: Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization
---
{% raw %}

# Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization

## SYNOPSIS

Get list of conflicting packages during Docker migration for organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization [-Org] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHPackageDockerMigrationConflictingPackagesForOrganization

## DESCRIPTION

The Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization cmdlet invokes the GET method of the /orgs/{org}/docker/conflicts endpoint (Get list of conflicting packages during Docker migration for organization)

Lists all packages that are in a specific organization, are readable by the requesting user, and that encountered a conflict during a Docker migration.

OAuth app tokens and personal access tokens (classic) need the 'read:packages' scope to use this endpoint.

Endpoint: GET /orgs/{org}/docker/conflicts
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization -Org 'github'
```

Invokes GET /orgs/{org}/docker/conflicts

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: packages/list-docker-migration-conflicting-packages-for-organization
Category: packages / packages
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-organization
https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization.html)
- [https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-organization
https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization.html]()
{% endraw %}
