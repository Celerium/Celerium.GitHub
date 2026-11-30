---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser
---
{% raw %}

# Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser

## SYNOPSIS

Set selected repositories for a user secret

## SYNTAX

### Default (Default)

```
Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser [-SecretName] <string>
 -SelectedRepositoryIds <long[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser [-SecretName] <string> -Body <Object>
 [-SelectedRepositoryIds <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCodespaceRepositoriesForSecretForAuthenticatedUser

## DESCRIPTION

The Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser cmdlet invokes the PUT method of the /user/codespaces/secrets/{secret_name}/repositories endpoint (Set selected repositories for a user secret)

Select the repositories that will use a user's development environment secret.

The authenticated user must have Codespaces access to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'codespace' or 'codespace:secrets' scope to use this endpoint.

Endpoint: PUT /user/codespaces/secrets/{secret_name}/repositories
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }
```

Invokes PUT /user/codespaces/secrets/{secret_name}/repositories

### EXAMPLE 2

```powershell
' -Body @{ selected_repository_ids = 1, 2 }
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

### -SecretName

The name of the secret.

Path parameter [ secret_name ]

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

An array of repository ids for which a codespace can access the secret.
You can manage the list of selected repositories using the List selected repositories for a user secret (https://docs.github.com/rest/codespaces/secrets#list-selected-repositories-for-a-user-secret), Add a selected repository to a user secret (https://docs.github.com/rest/codespaces/secrets#add-a-selected-repository-to-a-user-secret), and Remove a selected repository from a user secret (https://docs.github.com/rest/codespaces/secrets#remove-a-selected-repository-from-a-user-secret) endpoints.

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

OperationId: codespaces/set-repositories-for-secret-for-authenticated-user
Category: codespaces / secrets
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#set-selected-repositories-for-a-user-secret
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser.html)
- [https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#set-selected-repositories-for-a-user-secret
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser.html]()
{% endraw %}
