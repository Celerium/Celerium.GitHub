---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceAccess.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Set-GitHubCodespaceAccess
---
{% raw %}

# Set-GitHubCodespaceAccess

## SYNOPSIS

Manage access control for organization codespaces

## SYNTAX

### Default (Default)

```
Set-GitHubCodespaceAccess [-Org] <string> -Visibility <string> [-SelectedUsernames <string[]>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCodespaceAccess [-Org] <string> -Body <Object> [-Visibility <string>]
 [-SelectedUsernames <string[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCodespaceAccess

## DESCRIPTION

The Set-GitHubCodespaceAccess cmdlet invokes the PUT method of the /orgs/{org}/codespaces/access endpoint (Manage access control for organization codespaces)

Sets which users can access codespaces in an organization.
This is synonymous with granting or revoking codespaces access permissions for users according to the visibility.
OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: PUT /orgs/{org}/codespaces/access
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCodespaceAccess -Org 'github' -Visibility 'disabled' -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/codespaces/access

### EXAMPLE 2

```powershell
Set-GitHubCodespaceAccess -Org 'github' -Body @{ visibility = 'disabled' }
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

### -SelectedUsernames

The usernames of the organization members who should have access to codespaces in the organization.
Required when 'visibility' is 'selected_members'.
The provided list of usernames will replace any existing value.

Body property [ selected_usernames ]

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

### -Visibility

Which users can access codespaces in the organization.
'disabled' means that no users can access codespaces in the organization.

Required unless -Body is used

Allowed values:
'disabled', 'selected_members', 'all_members', 'all_members_and_outside_collaborators'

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

OperationId: codespaces/set-codespaces-access
Category: codespaces / organizations
Deprecated: this endpoint is deprecated by GitHub
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#manage-access-control-for-organization-codespaces
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceAccess.html)
- [https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#manage-access-control-for-organization-codespaces
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceAccess.html]()
{% endraw %}
