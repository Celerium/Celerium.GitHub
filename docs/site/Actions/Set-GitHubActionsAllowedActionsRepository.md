---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsAllowedActionsRepository.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Set-GitHubActionsAllowedActionsRepository
---
{% raw %}

# Set-GitHubActionsAllowedActionsRepository

## SYNOPSIS

Set allowed actions and reusable workflows for a repository

## SYNTAX

### __AllParameterSets

```
Set-GitHubActionsAllowedActionsRepository [-Owner] <string> [-Repo] <string> [-GithubOwnedAllowed]
 [-VerifiedAllowed] [-PatternsAllowed <string[]>] [-Body <Object>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActionsAllowedActionsRepository

## DESCRIPTION

The Set-GitHubActionsAllowedActionsRepository cmdlet invokes the PUT method of the /repos/{owner}/{repo}/actions/permissions/selected-actions endpoint (Set allowed actions and reusable workflows for a repository)

Sets the actions and reusable workflows that are allowed in a repository.
To use this endpoint, the repository permission policy for 'allowed_actions' must be configured to 'selected'.
For more information, see "Set GitHub Actions permissions for a repository (#set-github-actions-permissions-for-a-repository)."

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: PUT /repos/{owner}/{repo}/actions/permissions/selected-actions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubActionsAllowedActionsRepository -Owner 'octocat' -Repo 'Hello-World'
```

Invokes PUT /repos/{owner}/{repo}/actions/permissions/selected-actions

### EXAMPLE 2

```powershell
Set-GitHubActionsAllowedActionsRepository -Owner 'octocat' -Repo 'Hello-World' -Body @{ github_owned_allowed = $true }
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

### -GithubOwnedAllowed

Whether GitHub-owned actions are allowed.
For example, this includes the actions in the 'actions' organization.

Body property [ github_owned_allowed ]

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

### -PatternsAllowed

Specifies a list of string-matching patterns to allow specific action(s) and reusable workflow(s).
Wildcards, tags, and SHAs are allowed.
For example, 'monalisa/octocat@*', 'monalisa/octocat@v2', 'monalisa/*'.
[!NOTE]
The 'patterns_allowed' setting only applies to public repositories.

Body property [ patterns_allowed ]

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

### -VerifiedAllowed

Whether actions from GitHub Marketplace verified creators are allowed.
Set to 'true' to allow all actions by GitHub Marketplace verified creators.

Body property [ verified_allowed ]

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

OperationId: actions/set-allowed-actions-repository
Category: actions / permissions


## RELATED LINKS

- [](https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-allowed-actions-and-reusable-workflows-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsAllowedActionsRepository.html)
- [https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-allowed-actions-and-reusable-workflows-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsAllowedActionsRepository.html]()
{% endraw %}
