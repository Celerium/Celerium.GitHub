---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppRepoFromInstallationForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Remove-GitHubAppRepoFromInstallationForAuthenticatedUser
---
{% raw %}

# Remove-GitHubAppRepoFromInstallationForAuthenticatedUser

## SYNOPSIS

Remove a repository from an app installation

## SYNTAX

### __AllParameterSets

```
Remove-GitHubAppRepoFromInstallationForAuthenticatedUser [-InstallationId] <long>
 [-RepositoryId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveAppRepoFromInstallationForAuthenticatedUser

## DESCRIPTION

The Remove-GitHubAppRepoFromInstallationForAuthenticatedUser cmdlet invokes the DELETE method of the /user/installations/{installation_id}/repositories/{repository_id} endpoint (Remove a repository from an app installation)

Remove a single repository from an installation.
The authenticated user must have admin access to the repository.
The installation must have the 'repository_selection' of 'selected'.

To use a PAT (classic) with this endpoint, the 'repo' scope is required

Endpoint: DELETE /user/installations/{installation_id}/repositories/{repository_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubAppRepoFromInstallationForAuthenticatedUser -InstallationId 1 -RepositoryId 1
```

Invokes DELETE /user/installations/{installation_id}/repositories/{repository_id}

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

### -InstallationId

The unique identifier of the installation.

Path parameter [ installation_id ]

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

### -RepositoryId

The unique identifier of the repository.

Path parameter [ repository_id ]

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: apps/remove-repo-from-installation-for-authenticated-user
Category: apps / installations


## RELATED LINKS

- [](https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#remove-a-repository-from-an-app-installation
https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppRepoFromInstallationForAuthenticatedUser.html)
- [https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#remove-a-repository-from-an-app-installation
https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppRepoFromInstallationForAuthenticatedUser.html]()
{% endraw %}
