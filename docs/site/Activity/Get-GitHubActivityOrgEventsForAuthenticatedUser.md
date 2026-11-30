---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityOrgEventsForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Get-GitHubActivityOrgEventsForAuthenticatedUser
---
{% raw %}

# Get-GitHubActivityOrgEventsForAuthenticatedUser

## SYNOPSIS

List organization events for the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubActivityOrgEventsForAuthenticatedUser [-Username] <string> [-Org] <string>
 [-PerPage <long>] [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActivityOrgEventsForAuthenticatedUser

## DESCRIPTION

The Get-GitHubActivityOrgEventsForAuthenticatedUser cmdlet invokes the GET method of the /users/{username}/events/orgs/{org} endpoint (List organization events for the authenticated user)

This is the user's organization dashboard.
You must be authenticated as the user to view this.
[!NOTE]
This API is not built to serve real-time use cases.
Depending on the time of day, event latency can be anywhere from 30s to 6h.

Endpoint: GET /users/{username}/events/orgs/{org}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActivityOrgEventsForAuthenticatedUser -Username 'octocat' -Org 'github'
```

Invokes GET /users/{username}/events/orgs/{org}

### EXAMPLE 2

```powershell
Get-GitHubActivityOrgEventsForAuthenticatedUser -Username 'octocat' -Org 'github' -AllResults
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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

OperationId: activity/list-org-events-for-authenticated-user
Category: activity / events
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-organization-events-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityOrgEventsForAuthenticatedUser.html)
- [https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-organization-events-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityOrgEventsForAuthenticatedUser.html]()
{% endraw %}
