---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Dependabot
PlatyPS schema version: 2024-05-01
title: Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise
---
{% raw %}

# Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise

## SYNOPSIS

Set the default repository access level for Dependabot in an enterprise

## SYNTAX

### Default (Default)

```
Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise [-Enterprise] <string>
 -DefaultLevel <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise [-Enterprise] <string> -Body <Object>
 [-DefaultLevel <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetDependabotRepositoryAccessDefaultLevelForEnterprise

## DESCRIPTION

The Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise cmdlet invokes the PUT method of the /enterprises/{enterprise}/dependabot/repository-access/default-level endpoint (Set the default repository access level for Dependabot in an enterprise)

Sets the default level of repository access Dependabot will have while performing an update across organizations in the enterprise.
Available values are:
- 'public' - Dependabot will only have access to public repositories, unless access is explicitly granted to non-public repositories.
- 'internal' - Dependabot will only have access to public and internal repositories, unless access is explicitly granted to private repositories.

The authenticated user must be an enterprise owner to use this endpoint.

Endpoint: PUT /enterprises/{enterprise}/dependabot/repository-access/default-level
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -DefaultLevel 'public' -Body @{ key = 'value' }
```

Invokes PUT /enterprises/{enterprise}/dependabot/repository-access/default-level

### EXAMPLE 2

```powershell
' -Body @{ default_level = 'public' }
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

### -DefaultLevel

The default repository access level for Dependabot updates.

Required unless -Body is used

Body property [ default_level ]

Allowed values:
'public', 'internal'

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

### -Enterprise

The slug version of the enterprise name.

Path parameter [ enterprise ]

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: dependabot/set-repository-access-default-level-for-enterprise
Category: dependabot / repository-access
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#set-the-default-repository-access-level-for-dependabot-in-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise.html)
- [https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#set-the-default-repository-access-level-for-dependabot-in-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise.html]()
{% endraw %}
