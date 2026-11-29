---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionRestrictionsForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Interactions
PlatyPS schema version: 2024-05-01
title: Set-GitHubInteractionRestrictionsForAuthenticatedUser
---
{% raw %}

# Set-GitHubInteractionRestrictionsForAuthenticatedUser

## SYNOPSIS

Set interaction restrictions for your public repositories

## SYNTAX

### Default (Default)

```
Set-GitHubInteractionRestrictionsForAuthenticatedUser -Limit <string> [-Expiry <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubInteractionRestrictionsForAuthenticatedUser -Body <Object> [-Limit <string>]
 [-Expiry <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetInteractionRestrictionsForAuthenticatedUser

## DESCRIPTION

The Set-GitHubInteractionRestrictionsForAuthenticatedUser cmdlet invokes the PUT method of the /user/interaction-limits endpoint (Set interaction restrictions for your public repositories)

Temporarily restricts which type of GitHub user can interact with your public repositories.
Setting the interaction limit at the user level will overwrite any interaction limits that are set for individual repositories owned by the user.

Endpoint: PUT /user/interaction-limits
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubInteractionRestrictionsForAuthenticatedUser -Limit 'existing_users' -Body @{ key = 'value' }
```

Invokes PUT /user/interaction-limits

### EXAMPLE 2

```powershell
Set-GitHubInteractionRestrictionsForAuthenticatedUser -Body @{ limit = 'existing_users' }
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

### -Expiry

The duration of the interaction restriction.
Default: 'one_day'.

Allowed values:
'one_day', 'three_days', 'one_week', 'one_month', 'six_months'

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

### -Limit

The type of GitHub user that can comment, open issues, or create pull requests while the interaction limit is in effect.

Required unless -Body is used

Allowed values:
'existing_users', 'contributors_only', 'collaborators_only'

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: interactions/set-restrictions-for-authenticated-user
Category: interactions / user
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#set-interaction-restrictions-for-your-public-repositories
https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionRestrictionsForAuthenticatedUser.html)
- [https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#set-interaction-restrictions-for-your-public-repositories
https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionRestrictionsForAuthenticatedUser.html]()
{% endraw %}
