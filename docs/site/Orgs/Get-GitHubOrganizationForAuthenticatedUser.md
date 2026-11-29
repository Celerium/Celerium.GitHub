---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationForAuthenticatedUser
---
{% raw %}

# Get-GitHubOrganizationForAuthenticatedUser

## SYNOPSIS

List organizations for the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationForAuthenticatedUser [-PerPage <long>] [-Page <long>] [-AllResults]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationForAuthenticatedUser

## DESCRIPTION

The Get-GitHubOrganizationForAuthenticatedUser cmdlet invokes the GET method of the /user/orgs endpoint (List organizations for the authenticated user)

List organizations for the authenticated user.

For OAuth app tokens and personal access tokens (classic), this endpoint only lists organizations that your authorization allows you to operate on in some way (e.g., you can list teams with 'read:org' scope, you can publicize your organization membership with 'user' scope, etc.).
Therefore, this API requires at least 'user' or 'read:org' scope for OAuth app tokens and personal access tokens (classic).
Requests with insufficient scope will receive a '403 Forbidden' response.
[!NOTE]
Requests using a fine-grained access token will receive a '200 Success' response with an empty list.

Endpoint: GET /user/orgs
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationForAuthenticatedUser
```

Invokes GET /user/orgs

### EXAMPLE 2

```powershell
Get-GitHubOrganizationForAuthenticatedUser -AllResults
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

OperationId: orgs/list-for-authenticated-user
Category: orgs / orgs
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationForAuthenticatedUser.html)
- [https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationForAuthenticatedUser.html]()
{% endraw %}
