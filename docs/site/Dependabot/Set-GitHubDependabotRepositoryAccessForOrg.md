---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryAccessForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Dependabot
PlatyPS schema version: 2024-05-01
title: Set-GitHubDependabotRepositoryAccessForOrg
---
{% raw %}

# Set-GitHubDependabotRepositoryAccessForOrg

## SYNOPSIS

Updates Dependabot's repository access list for an organization

## SYNTAX

### __AllParameterSets

```
Set-GitHubDependabotRepositoryAccessForOrg [-Org] <string> [-RepositoryIdsToAdd <long[]>]
 [-RepositoryIdsToRemove <long[]>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetDependabotRepositoryAccessForOrg

## DESCRIPTION

The Set-GitHubDependabotRepositoryAccessForOrg cmdlet invokes the PATCH method of the /orgs/{org}/dependabot/repository-access endpoint (Updates Dependabot's repository access list for an organization)

Updates repositories according to the list of repositories that organization admins have given Dependabot access to when they've updated dependencies.
[!NOTE]
This operation supports both server-to-server and user-to-server access.
Unauthorized users will not see the existence of this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

Example request body:

{
"repository_ids_to_add": [123, 456],
"repository_ids_to_remove": [789]
}

Endpoint: PATCH /orgs/{org}/dependabot/repository-access
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubDependabotRepositoryAccessForOrg -Org 'github'
```

Invokes PATCH /orgs/{org}/dependabot/repository-access

### EXAMPLE 2

```powershell
Set-GitHubDependabotRepositoryAccessForOrg -Org 'github' -Body @{ repository_ids_to_add = 1, 2 }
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

### -RepositoryIdsToAdd

List of repository IDs to add.

Body property [ repository_ids_to_add ]

```yaml
Type: System.Int64[]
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

### -RepositoryIdsToRemove

List of repository IDs to remove.

Body property [ repository_ids_to_remove ]

```yaml
Type: System.Int64[]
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

OperationId: dependabot/update-repository-access-for-org
Category: dependabot / repository-access


## RELATED LINKS

- [](https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#updates-dependabots-repository-access-list-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryAccessForOrg.html)
- [https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#updates-dependabots-repository-access-list-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryAccessForOrg.html]()
{% endraw %}
