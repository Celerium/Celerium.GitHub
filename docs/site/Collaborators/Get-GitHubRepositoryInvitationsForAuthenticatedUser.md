---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Collaborators/Get-GitHubRepositoryInvitationsForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Collaborators
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryInvitationsForAuthenticatedUser
---
{% raw %}

# Get-GitHubRepositoryInvitationsForAuthenticatedUser

## SYNOPSIS

List repository invitations for the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryInvitationsForAuthenticatedUser [-PerPage <long>] [-Page <long>] [-AllResults]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryInvitationsForAuthenticatedUser

## DESCRIPTION

The Get-GitHubRepositoryInvitationsForAuthenticatedUser cmdlet invokes the GET method of the /user/repository_invitations endpoint (List repository invitations for the authenticated user)

When authenticating as a user, this endpoint will list all currently open repository invitations for that user.

Endpoint: GET /user/repository_invitations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryInvitationsForAuthenticatedUser
```

Invokes GET /user/repository_invitations

### EXAMPLE 2

```powershell
Get-GitHubRepositoryInvitationsForAuthenticatedUser -AllResults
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

OperationId: repos/list-invitations-for-authenticated-user
Category: collaborators / invitations
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Collaborators/Get-GitHubRepositoryInvitationsForAuthenticatedUser.html)
- [https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Collaborators/Get-GitHubRepositoryInvitationsForAuthenticatedUser.html]()
{% endraw %}
