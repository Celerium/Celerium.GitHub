---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserIssueFieldsForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: Get-GitHubUserIssueFieldsForAuthenticatedUser
---
{% raw %}

# Get-GitHubUserIssueFieldsForAuthenticatedUser

## SYNOPSIS

List issue fields

## SYNTAX

### __AllParameterSets

```
Get-GitHubUserIssueFieldsForAuthenticatedUser [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHUserIssueFieldsForAuthenticatedUser

## DESCRIPTION

The Get-GitHubUserIssueFieldsForAuthenticatedUser cmdlet invokes the GET method of the /user/issue-fields endpoint (List issue fields)

Lists all issue fields for the authenticated user.
OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

Endpoint: GET /user/issue-fields
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubUserIssueFieldsForAuthenticatedUser
```

Invokes GET /user/issue-fields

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

OperationId: users/list-issue-fields-for-authenticated-user
Category: users / issue-fields
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#list-issue-fields
https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserIssueFieldsForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#list-issue-fields
https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserIssueFieldsForAuthenticatedUser.html]()
{% endraw %}
