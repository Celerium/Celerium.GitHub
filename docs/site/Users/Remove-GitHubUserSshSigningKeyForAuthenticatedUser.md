---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserSshSigningKeyForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: Remove-GitHubUserSshSigningKeyForAuthenticatedUser
---
{% raw %}

# Remove-GitHubUserSshSigningKeyForAuthenticatedUser

## SYNOPSIS

Delete an SSH signing key for the authenticated user

## SYNTAX

### __AllParameterSets

```
Remove-GitHubUserSshSigningKeyForAuthenticatedUser [-SshSigningKeyId] <long> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveUserSshSigningKeyForAuthenticatedUser

## DESCRIPTION

The Remove-GitHubUserSshSigningKeyForAuthenticatedUser cmdlet invokes the DELETE method of the /user/ssh_signing_keys/{ssh_signing_key_id} endpoint (Delete an SSH signing key for the authenticated user)

Deletes an SSH signing key from the authenticated user's GitHub account.

OAuth app tokens and personal access tokens (classic) need the 'admin:ssh_signing_key' scope to use this endpoint.

Endpoint: DELETE /user/ssh_signing_keys/{ssh_signing_key_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubUserSshSigningKeyForAuthenticatedUser -SshSigningKeyId 1
```

Invokes DELETE /user/ssh_signing_keys/{ssh_signing_key_id}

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

### -SshSigningKeyId

The unique identifier of the SSH signing key.

Path parameter [ ssh_signing_key_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: users/delete-ssh-signing-key-for-authenticated-user
Category: users / ssh-signing-keys
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#delete-an-ssh-signing-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserSshSigningKeyForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#delete-an-ssh-signing-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserSshSigningKeyForAuthenticatedUser.html]()
{% endraw %}
