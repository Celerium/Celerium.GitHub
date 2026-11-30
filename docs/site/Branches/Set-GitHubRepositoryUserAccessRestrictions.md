---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Branches/Set-GitHubRepositoryUserAccessRestrictions.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Branches
PlatyPS schema version: 2024-05-01
title: Set-GitHubRepositoryUserAccessRestrictions
---
{% raw %}

# Set-GitHubRepositoryUserAccessRestrictions

## SYNOPSIS

Set user access restrictions

## SYNTAX

### Default (Default)

```
Set-GitHubRepositoryUserAccessRestrictions [-Owner] <string> [-Repo] <string> [-Branch] <string>
 -Users <string[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubRepositoryUserAccessRestrictions [-Owner] <string> [-Repo] <string> [-Branch] <string>
 -Body <Object> [-Users <string[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetRepositoryUserAccessRestrictions

## DESCRIPTION

The Set-GitHubRepositoryUserAccessRestrictions cmdlet invokes the PUT method of the /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users endpoint (Set user access restrictions)

Protected branches are available in public repositories with GitHub Free and GitHub Free for organizations, and in public and private repositories with GitHub Pro, GitHub Team, GitHub Enterprise Cloud, and GitHub Enterprise Server.
For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

Replaces the list of people that have push access to this branch.
This removes all people that previously had push access and grants push access to the new list of people.

| Type | Description |
| ------- | ----------------------------------------------------------------------------------------------------------------------------- |
| 'array' | Usernames for people who can have push access.
Note: The list of users, apps, and teams in total is limited to 100 items.
|

Endpoint: PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Users 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users

### EXAMPLE 2

```powershell
' -Body @{ users = 'value1', 'value2' }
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

### -Branch

The name of the branch.
Cannot contain wildcard characters.
To use wildcard characters in branch names, use the GraphQL API (https://docs.github.com/graphql).

Path parameter [ branch ]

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

### -Users

The username for users

Required unless -Body is used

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

OperationId: repos/set-user-access-restrictions
Category: branches / branch-protection


## RELATED LINKS

- [](https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-user-access-restrictions
https://celerium.github.io/Celerium.GitHub/site/Branches/Set-GitHubRepositoryUserAccessRestrictions.html)
- [https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-user-access-restrictions
https://celerium.github.io/Celerium.GitHub/site/Branches/Set-GitHubRepositoryUserAccessRestrictions.html]()
{% endraw %}
