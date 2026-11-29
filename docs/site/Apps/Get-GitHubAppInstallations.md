---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallations.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Get-GitHubAppInstallations
---
{% raw %}

# Get-GitHubAppInstallations

## SYNOPSIS

List installations for the authenticated app

## SYNTAX

### __AllParameterSets

```
Get-GitHubAppInstallations [-PerPage <long>] [-Page <long>] [-Since <datetime>] [-Outdated <string>]
 [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAppInstallations

## DESCRIPTION

The Get-GitHubAppInstallations cmdlet invokes the GET method of the /app/installations endpoint (List installations for the authenticated app)

The permissions the installation has are included under the 'permissions' key.

You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

Endpoint: GET /app/installations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAppInstallations
```

Invokes GET /app/installations

### EXAMPLE 2

```powershell
Get-GitHubAppInstallations -AllResults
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

### -Outdated

The outdated value of the request

Query parameter [ outdated ]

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

### -Since

Only show results that were last updated after the given time.
This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

Query parameter [ since ]

```yaml
Type: System.DateTime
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

OperationId: apps/list-installations
Category: apps / apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#list-installations-for-the-authenticated-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallations.html)
- [https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#list-installations-for-the-authenticated-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallations.html]()
{% endraw %}
