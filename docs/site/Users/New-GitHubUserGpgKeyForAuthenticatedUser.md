---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserGpgKeyForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: New-GitHubUserGpgKeyForAuthenticatedUser
---
{% raw %}

# New-GitHubUserGpgKeyForAuthenticatedUser

## SYNOPSIS

Create a GPG key for the authenticated user

## SYNTAX

### Default (Default)

```
New-GitHubUserGpgKeyForAuthenticatedUser -ArmoredPublicKey <string> [-Name <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubUserGpgKeyForAuthenticatedUser -Body <Object> [-ArmoredPublicKey <string>]
 [-Name <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewUserGpgKeyForAuthenticatedUser

## DESCRIPTION

The New-GitHubUserGpgKeyForAuthenticatedUser cmdlet invokes the POST method of the /user/gpg_keys endpoint (Create a GPG key for the authenticated user)

Adds a GPG key to the authenticated user's GitHub account.

OAuth app tokens and personal access tokens (classic) need the 'write:gpg_key' scope to use this endpoint.

Endpoint: POST /user/gpg_keys
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Body @{ key = 'value' }
```

Invokes POST /user/gpg_keys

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

### -ArmoredPublicKey

A GPG key in ASCII-armored format.

Required unless -Body is used

Body property [ armored_public_key ]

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

### -Name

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

OperationId: users/create-gpg-key-for-authenticated-user
Category: users / gpg-keys
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#create-a-gpg-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserGpgKeyForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#create-a-gpg-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserGpgKeyForAuthenticatedUser.html]()
{% endraw %}
