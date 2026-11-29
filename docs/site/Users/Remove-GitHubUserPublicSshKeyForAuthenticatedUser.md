---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserPublicSshKeyForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: Remove-GitHubUserPublicSshKeyForAuthenticatedUser
---
{% raw %}

# Remove-GitHubUserPublicSshKeyForAuthenticatedUser

## SYNOPSIS

Delete a public SSH key for the authenticated user

## SYNTAX

### __AllParameterSets

```
Remove-GitHubUserPublicSshKeyForAuthenticatedUser [-KeyId] <long> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveUserPublicSshKeyForAuthenticatedUser

## DESCRIPTION

The Remove-GitHubUserPublicSshKeyForAuthenticatedUser cmdlet invokes the DELETE method of the /user/keys/{key_id} endpoint (Delete a public SSH key for the authenticated user)

Removes a public SSH key from the authenticated user's GitHub account.

OAuth app tokens and personal access tokens (classic) need the 'admin:public_key' scope to use this endpoint.

Endpoint: DELETE /user/keys/{key_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubUserPublicSshKeyForAuthenticatedUser -KeyId 1
```

Invokes DELETE /user/keys/{key_id}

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

### -KeyId

The unique identifier of the key.

Path parameter [ key_id ]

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

OperationId: users/delete-public-ssh-key-for-authenticated-user
Category: users / keys
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#delete-a-public-ssh-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserPublicSshKeyForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#delete-a-public-ssh-key-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserPublicSshKeyForAuthenticatedUser.html]()
{% endraw %}
