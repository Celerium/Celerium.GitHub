---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserAddEmailForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: New-GitHubUserAddEmailForAuthenticatedUser
---
{% raw %}

# New-GitHubUserAddEmailForAuthenticatedUser

## SYNOPSIS

Add an email address for the authenticated user

## SYNTAX

### __AllParameterSets

```
New-GitHubUserAddEmailForAuthenticatedUser [-Emails <string[]>] [-Body <Object>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewUserAddEmailForAuthenticatedUser

## DESCRIPTION

The New-GitHubUserAddEmailForAuthenticatedUser cmdlet invokes the POST method of the /user/emails endpoint (Add an email address for the authenticated user)

OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

Endpoint: POST /user/emails
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubUserAddEmailForAuthenticatedUser
```

Invokes POST /user/emails

### EXAMPLE 2

```powershell
New-GitHubUserAddEmailForAuthenticatedUser -Body @{ emails = 'value1', 'value2' }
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

### -Emails

Adds one or more email addresses to your GitHub account.
Must contain at least one email address.
Note: Alternatively, you can pass a single email address or an 'array' of emails addresses directly, but we recommend that you pass an object using the 'emails' key.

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

OperationId: users/add-email-for-authenticated-user
Category: users / emails
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#add-an-email-address-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserAddEmailForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#add-an-email-address-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserAddEmailForAuthenticatedUser.html]()
{% endraw %}
