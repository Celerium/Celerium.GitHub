---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationImmutableReleasesSettingsRepositories.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Set-GitHubOrganizationImmutableReleasesSettingsRepositories
---
{% raw %}

# Set-GitHubOrganizationImmutableReleasesSettingsRepositories

## SYNOPSIS

Set selected repositories for immutable releases enforcement

## SYNTAX

### Default (Default)

```
Set-GitHubOrganizationImmutableReleasesSettingsRepositories [-Org] <string>
 -SelectedRepositoryIds <long[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubOrganizationImmutableReleasesSettingsRepositories [-Org] <string> -Body <Object>
 [-SelectedRepositoryIds <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetOrganizationImmutableReleasesSettingsRepositories

## DESCRIPTION

The Set-GitHubOrganizationImmutableReleasesSettingsRepositories cmdlet invokes the PUT method of the /orgs/{org}/settings/immutable-releases/repositories endpoint (Set selected repositories for immutable releases enforcement)

Replaces all repositories that have been selected for immutable releases enforcement in an organization.
To use this endpoint, the organization immutable releases policy for 'enforced_repositories' must be configured to 'selected'.

OAuth tokens and personal access tokens (classic) need the 'admin:org' or 'repo' scope to use this endpoint.

Endpoint: PUT /orgs/{org}/settings/immutable-releases/repositories
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubOrganizationImmutableReleasesSettingsRepositories -Org 'github' -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/settings/immutable-releases/repositories

### EXAMPLE 2

```powershell
Set-GitHubOrganizationImmutableReleasesSettingsRepositories -Org 'github' -Body @{ selected_repository_ids = 1, 2 }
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

### -SelectedRepositoryIds

An array of repository ids for which immutable releases enforcement should be applied.
You can only provide a list of repository ids when the 'enforced_repositories' is set to 'selected'.
You can add and remove individual repositories using the Enable a selected repository for immutable releases in an organization (https://docs.github.com/rest/orgs/orgs#enable-a-selected-repository-for-immutable-releases-in-an-organization) and Disable a selected repository for immutable releases in an organization (https://docs.github.com/rest/orgs/orgs#disable-a-selected-repository-for-immutable-releases-in-an-organization) endpoints.

Required unless -Body is used

Body property [ selected_repository_ids ]

```yaml
Type: System.Int64[]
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

OperationId: orgs/set-immutable-releases-settings-repositories
Category: orgs / orgs


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#set-selected-repositories-for-immutable-releases-enforcement
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationImmutableReleasesSettingsRepositories.html)
- [https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#set-selected-repositories-for-immutable-releases-enforcement
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationImmutableReleasesSettingsRepositories.html]()
{% endraw %}
