---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserSshSigningKeysForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: Get-GitHubUserSshSigningKeysForAuthenticatedUser
---
{% raw %}

# Get-GitHubUserSshSigningKeysForAuthenticatedUser

## SYNOPSIS

List SSH signing keys for the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubUserSshSigningKeysForAuthenticatedUser [-PerPage <long>] [-Page <long>] [-AllResults]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHUserSshSigningKeysForAuthenticatedUser

## DESCRIPTION

The Get-GitHubUserSshSigningKeysForAuthenticatedUser cmdlet invokes the GET method of the /user/ssh_signing_keys endpoint (List SSH signing keys for the authenticated user)

Lists the SSH signing keys for the authenticated user's GitHub account.

OAuth app tokens and personal access tokens (classic) need the 'read:ssh_signing_key' scope to use this endpoint.

Endpoint: GET /user/ssh_signing_keys
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubUserSshSigningKeysForAuthenticatedUser
```

Invokes GET /user/ssh_signing_keys

### EXAMPLE 2

```powershell
Get-GitHubUserSshSigningKeysForAuthenticatedUser -AllResults
```

Returns the items of every page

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

### -AllResults

Follows the pagination links & returns the items of every page.
100 items are requested per page unless the per page parameter is used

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

### -Page

The page number of the results to fetch.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ page ]

Default value: 1

```yaml
Type: System.Int64
DefaultValue: 0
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

### -PerPage

The number of results per page (max 100).
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ per_page ]

Default value: 30

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: users/list-ssh-signing-keys-for-authenticated-user
Category: users / ssh-signing-keys
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserSshSigningKeysForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserSshSigningKeysForAuthenticatedUser.html]()
{% endraw %}
