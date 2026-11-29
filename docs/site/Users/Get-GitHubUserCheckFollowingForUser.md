---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckFollowingForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: Get-GitHubUserCheckFollowingForUser
---
{% raw %}

# Get-GitHubUserCheckFollowingForUser

## SYNOPSIS

Check if a user follows another user

## SYNTAX

### __AllParameterSets

```
Get-GitHubUserCheckFollowingForUser [-Username] <string> [-TargetUser] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHUserCheckFollowingForUser

## DESCRIPTION

The Get-GitHubUserCheckFollowingForUser cmdlet invokes the GET method of the /users/{username}/following/{target_user} endpoint (Check if a user follows another user)

Endpoint: GET /users/{username}/following/{target_user}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /users/{username}/following/{target_user}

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

### -TargetUser

The target_user value of the request

Path parameter [ target_user ]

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

OperationId: users/check-following-for-user
Category: users / followers
Boolean endpoint: returns $true for a 204 response & $false for a 404 response


## RELATED LINKS

- [](https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-user-follows-another-user
https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckFollowingForUser.html)
- [https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-user-follows-another-user
https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserCheckFollowingForUser.html]()
{% endraw %}
