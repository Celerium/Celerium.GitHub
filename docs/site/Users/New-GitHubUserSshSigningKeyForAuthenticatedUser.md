---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserSshSigningKeyForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: New-GitHubUserSshSigningKeyForAuthenticatedUser
---
{% raw %}

# New-GitHubUserSshSigningKeyForAuthenticatedUser

## SYNOPSIS

Create a SSH signing key for the authenticated user

## SYNTAX

### Default (Default)

```
New-GitHubUserSshSigningKeyForAuthenticatedUser -Key <string> [-Title <string>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubUserSshSigningKeyForAuthenticatedUser -Body <Object> [-Key <string>] [-Title <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewUserSshSigningKeyForAuthenticatedUser

## DESCRIPTION

The New-GitHubUserSshSigningKeyForAuthenticatedUser cmdlet invokes the POST method of the /user/ssh_signing_keys endpoint (Create a SSH signing key for the authenticated user)

Creates an SSH signing key for the authenticated user's GitHub account.

OAuth app tokens and personal access tokens (classic) need the 'write:ssh_signing_key' scope to use this endpoint.

Endpoint: POST /user/ssh_signing_keys
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubUserSshSigningKeyForAuthenticatedUser -Key '2Sg8iYjAxxmI2LvUXpJjkYrMxURPc8r+dB7TJyvv1234' -Body @{ key = 'value' }
```

Invokes POST /user/ssh_signing_keys

### EXAMPLE 2

```powershell
New-GitHubUserSshSigningKeyForAuthenticatedUser -Body @{ key = '2Sg8iYjAxxmI2LvUXpJjkYrMxURPc8r+dB7TJyvv1234' }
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

### -Key

The public SSH key to add to your GitHub account.
For more information, see "Checking for existing SSH keys (https://docs.github.com/authentication/connecting-to-github-with-ssh/checking-for-existing-ssh-keys)."

Required unless -Body is used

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

### -Title

A descriptive name for the new key.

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

OperationId: users/create-ssh-signing-key-for-authenticated-user
Category: users / ssh-signing-keys
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#create-a-ssh-signing-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserSshSigningKeyForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#create-a-ssh-signing-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserSshSigningKeyForAuthenticatedUser.html]()
{% endraw %}
