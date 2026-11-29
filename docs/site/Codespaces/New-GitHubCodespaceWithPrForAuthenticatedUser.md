---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceWithPrForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: New-GitHubCodespaceWithPrForAuthenticatedUser
---
{% raw %}

# New-GitHubCodespaceWithPrForAuthenticatedUser

## SYNOPSIS

Create a codespace from a pull request

## SYNTAX

### __AllParameterSets

```
New-GitHubCodespaceWithPrForAuthenticatedUser [-Owner] <string> [-Repo] <string>
 [-PullNumber] <long> [-Location <string>] [-Geo <string>] [-ClientIp <string>] [-Machine <string>]
 [-DevcontainerPath <string>] [-MultiRepoPermissionsOptOut] [-WorkingDirectory <string>]
 [-IdleTimeoutMinutes <long>] [-DisplayName <string>] [-RetentionPeriodMinutes <long>]
 [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCodespaceWithPrForAuthenticatedUser

## DESCRIPTION

The New-GitHubCodespaceWithPrForAuthenticatedUser cmdlet invokes the POST method of the /repos/{owner}/{repo}/pulls/{pull_number}/codespaces endpoint (Create a codespace from a pull request)

Creates a codespace owned by the authenticated user for the specified pull request.

OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

Endpoint: POST /repos/{owner}/{repo}/pulls/{pull_number}/codespaces
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCodespaceWithPrForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1
```

Invokes POST /repos/{owner}/{repo}/pulls/{pull_number}/codespaces

### EXAMPLE 2

```powershell
' }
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

### -ClientIp

IP for location auto-detection when proxying a request

Body property [ client_ip ]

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

### -DevcontainerPath

Path to devcontainer.json config to use for this codespace

Body property [ devcontainer_path ]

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

### -DisplayName

Display name for this codespace

Body property [ display_name ]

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

### -Geo

The geographic area for this codespace.
If not specified, the value is assigned by IP.
This property replaces 'location', which is closing down.

Allowed values:
'EuropeWest', 'SoutheastAsia', 'UsEast', 'UsWest'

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

### -IdleTimeoutMinutes

Time in minutes before codespace stops from inactivity

Body property [ idle_timeout_minutes ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Location

The requested location for a new codespace.
Best efforts are made to respect this upon creation.
Assigned by IP if not provided.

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

### -Machine

Machine type to use for this codespace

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

### -MultiRepoPermissionsOptOut

Whether to authorize requested permissions from devcontainer.json

Body property [ multi_repo_permissions_opt_out ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -PullNumber

The number that identifies the pull request.

Path parameter [ pull_number ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -RetentionPeriodMinutes

Duration in minutes after codespace has gone idle in which it will be deleted.
Must be integer minutes between 0 and 43200 (30 days).

Body property [ retention_period_minutes ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -WorkingDirectory

Working directory for this codespace

Body property [ working_directory ]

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

OperationId: codespaces/create-with-pr-for-authenticated-user
Category: codespaces / codespaces
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-from-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceWithPrForAuthenticatedUser.html)
- [https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-from-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceWithPrForAuthenticatedUser.html]()
{% endraw %}
