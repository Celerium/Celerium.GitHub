---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationDisableSelectedRepositoryImmutableReleasesOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Remove-GitHubOrganizationDisableSelectedRepositoryImmutableReleasesOrganization
---
{% raw %}

# Remove-GitHubOrganizationDisableSelectedRepositoryImmutableReleasesOrganization

## SYNOPSIS

Disable a selected repository for immutable releases in an organization

## SYNTAX

### __AllParameterSets

```
Remove-GitHubOrganizationDisableSelectedRepositoryImmutableReleasesOrganization [-Org] <string>
 [-RepositoryId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveOrganizationDisableSelectedRepositoryImmutableReleasesOrganization

## DESCRIPTION

The Remove-GitHubOrganizationDisableSelectedRepositoryImmutableReleasesOrganization cmdlet invokes the DELETE method of the /orgs/{org}/settings/immutable-releases/repositories/{repository_id} endpoint (Disable a selected repository for immutable releases in an organization)

Removes a repository from the list of selected repositories that are enforced for immutable releases in an organization.
To use this endpoint, the organization immutable releases policy for 'enforced_repositories' must be configured to 'selected'.

OAuth tokens and personal access tokens (classic) need the 'admin:org' or 'repo' scope to use this endpoint.

Endpoint: DELETE /orgs/{org}/settings/immutable-releases/repositories/{repository_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubOrganizationDisableSelectedRepositoryImmutableReleasesOrganization -Org 'github' -RepositoryId 1
```

Invokes DELETE /orgs/{org}/settings/immutable-releases/repositories/{repository_id}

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

### System.String

{{ Fill in the Description }}

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: orgs/disable-selected-repository-immutable-releases-organization
Category: orgs / orgs


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#disable-a-selected-repository-for-immutable-releases-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationDisableSelectedRepositoryImmutableReleasesOrganization.html)
- [https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#disable-a-selected-repository-for-immutable-releases-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationDisableSelectedRepositoryImmutableReleasesOrganization.html]()
{% endraw %}
