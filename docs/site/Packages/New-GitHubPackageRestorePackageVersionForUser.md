---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Packages/New-GitHubPackageRestorePackageVersionForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Packages
PlatyPS schema version: 2024-05-01
title: New-GitHubPackageRestorePackageVersionForUser
---
{% raw %}

# New-GitHubPackageRestorePackageVersionForUser

## SYNOPSIS

Restore package version for a user

## SYNTAX

### __AllParameterSets

```
New-GitHubPackageRestorePackageVersionForUser [-Username] <string> [-PackageType] <string>
 [-PackageName] <string> [-PackageVersionId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewPackageRestorePackageVersionForUser

## DESCRIPTION

The New-GitHubPackageRestorePackageVersionForUser cmdlet invokes the POST method of the /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore endpoint (Restore package version for a user)

Restores a specific package version for a user.

You can restore a deleted package under the following conditions:
- The package was deleted within the last 30 days.
- The same package namespace and version is still available and not reused for a new package.
If the same package namespace is not available, you will not be able to restore your package.
In this scenario, to restore the deleted package, you must delete the new package that uses the deleted package's namespace first.

If the 'package_type' belongs to a GitHub Packages registry that supports granular permissions, the authenticated user must have admin permissions to the package.
For the list of these registries, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#granular-permissions-for-userorganization-scoped-packages)."

OAuth app tokens and personal access tokens (classic) need the 'read:packages' and 'write:packages' scopes to use this endpoint.
For more information, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#permissions-for-repository-scoped-packages)."

Endpoint: POST /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -PackageVersionId 1
```

Invokes POST /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore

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

### -PackageName

The name of the package.

Path parameter [ package_name ]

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

### -PackageType

The type of supported package.
Packages in GitHub's Gradle registry have the type 'maven'.
Docker images pushed to GitHub's Container registry ('ghcr.io') have the type 'container'.
You can use the type 'docker' to find images that were pushed to GitHub's Docker registry ('docker.pkg.github.com'), even if these have now been migrated to the Container registry.

Path parameter [ package_type ]

Allowed values:
'npm', 'maven', 'rubygems', 'docker', 'nuget', 'container'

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

### -PackageVersionId

Unique identifier of the package version.

Path parameter [ package_version_id ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

OperationId: packages/restore-package-version-for-user
Category: packages / packages
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-package-version-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Packages/New-GitHubPackageRestorePackageVersionForUser.html)
- [https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-package-version-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Packages/New-GitHubPackageRestorePackageVersionForUser.html]()
{% endraw %}
