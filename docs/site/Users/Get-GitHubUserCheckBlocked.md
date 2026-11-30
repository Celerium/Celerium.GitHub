---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckBlocked.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: Get-GitHubUserCheckBlocked
---
{% raw %}

# Get-GitHubUserCheckBlocked

## SYNOPSIS

Check if a user is blocked by the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubUserCheckBlocked [-Username] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHUserCheckBlocked

## DESCRIPTION

The Get-GitHubUserCheckBlocked cmdlet invokes the GET method of the /user/blocks/{username} endpoint (Check if a user is blocked by the authenticated user)

Returns a 204 if the given user is blocked by the authenticated user.
Returns a 404 if the given user is not blocked by the authenticated user, or if the given user account has been identified as spam by GitHub.

Endpoint: GET /user/blocks/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubUserCheckBlocked -Username 'octocat'
```

Invokes GET /user/blocks/{username}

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

### -Username

The handle for the GitHub user account.

Path parameter [ username ]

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

OperationId: users/check-blocked
Category: users / blocking
Not enabled for GitHub Apps
Boolean endpoint: returns $true for a 204 response & $false for a 404 response


## RELATED LINKS

- [](https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckBlocked.html)
- [https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckBlocked.html]()
{% endraw %}
