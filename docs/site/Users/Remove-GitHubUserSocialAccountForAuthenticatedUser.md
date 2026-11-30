---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserSocialAccountForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: Remove-GitHubUserSocialAccountForAuthenticatedUser
---
{% raw %}

# Remove-GitHubUserSocialAccountForAuthenticatedUser

## SYNOPSIS

Delete social accounts for the authenticated user

## SYNTAX

### Default (Default)

```
Remove-GitHubUserSocialAccountForAuthenticatedUser -AccountUrls <string[]> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
Remove-GitHubUserSocialAccountForAuthenticatedUser -Body <Object> [-AccountUrls <string[]>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveUserSocialAccountForAuthenticatedUser

## DESCRIPTION

The Remove-GitHubUserSocialAccountForAuthenticatedUser cmdlet invokes the DELETE method of the /user/social_accounts endpoint (Delete social accounts for the authenticated user)

Deletes one or more social accounts from the authenticated user's profile.

OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

Endpoint: DELETE /user/social_accounts
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubUserSocialAccountForAuthenticatedUser -AccountUrls 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes DELETE /user/social_accounts

### EXAMPLE 2

```powershell
Remove-GitHubUserSocialAccountForAuthenticatedUser -Body @{ account_urls = 'value1', 'value2' }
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

### -AccountUrls

Full URLs for the social media profiles to delete.

Required unless -Body is used

Body property [ account_urls ]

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

OperationId: users/delete-social-account-for-authenticated-user
Category: users / social-accounts


## RELATED LINKS

- [](https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#delete-social-accounts-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserSocialAccountForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#delete-social-accounts-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserSocialAccountForAuthenticatedUser.html]()
{% endraw %}
