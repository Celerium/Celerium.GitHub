---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceSetCodespacesAccessUsers.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: New-GitHubCodespaceSetCodespacesAccessUsers
---
{% raw %}

# New-GitHubCodespaceSetCodespacesAccessUsers

## SYNOPSIS

Add users to Codespaces access for an organization

## SYNTAX

### Default (Default)

```
New-GitHubCodespaceSetCodespacesAccessUsers [-Org] <string> -SelectedUsernames <string[]>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubCodespaceSetCodespacesAccessUsers [-Org] <string> -Body <Object>
 [-SelectedUsernames <string[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCodespaceSetCodespacesAccessUsers

## DESCRIPTION

The New-GitHubCodespaceSetCodespacesAccessUsers cmdlet invokes the POST method of the /orgs/{org}/codespaces/access/selected_users endpoint (Add users to Codespaces access for an organization)

Codespaces for the specified users will be billed to the organization.

To use this endpoint, the access settings for the organization must be set to 'selected_members'.
For information on how to change this setting, see "Manage access control for organization codespaces (https://docs.github.com/rest/codespaces/organizations#manage-access-control-for-organization-codespaces)."

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: POST /orgs/{org}/codespaces/access/selected_users
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCodespaceSetCodespacesAccessUsers -Org 'github' -SelectedUsernames 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/codespaces/access/selected_users

### EXAMPLE 2

```powershell
New-GitHubCodespaceSetCodespacesAccessUsers -Org 'github' -Body @{ selected_usernames = 'value1', 'value2' }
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

The usernames of the organization members and outside collaborators whose codespaces should be billed to the organization.

Required unless -Body is used

Body property [ selected_usernames ]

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

OperationId: codespaces/set-codespaces-access-users
Category: codespaces / organizations
Deprecated: this endpoint is deprecated by GitHub
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#add-users-to-codespaces-access-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceSetCodespacesAccessUsers.html)
- [https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#add-users-to-codespaces-access-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceSetCodespacesAccessUsers.html]()
{% endraw %}
