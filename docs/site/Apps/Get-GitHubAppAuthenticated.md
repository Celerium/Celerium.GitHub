---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppAuthenticated.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Get-GitHubAppAuthenticated
---
{% raw %}

# Get-GitHubAppAuthenticated

## SYNOPSIS

Get the authenticated app

## SYNTAX

### __AllParameterSets

```
Get-GitHubAppAuthenticated [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAppAuthenticated

## DESCRIPTION

The Get-GitHubAppAuthenticated cmdlet invokes the GET method of the /app endpoint (Get the authenticated app)

Returns the GitHub App associated with the authentication credentials used.
To see how many app installations are associated with this GitHub App, see the 'installations_count' in the response.
For more details about your app's installations, see the "List installations for the authenticated app (https://docs.github.com/rest/apps/apps#list-installations-for-the-authenticated-app)" endpoint.

You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

Endpoint: GET /app
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAppAuthenticated
```

Invokes GET /app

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

OperationId: apps/get-authenticated
Category: apps / apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-the-authenticated-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppAuthenticated.html)
- [https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-the-authenticated-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppAuthenticated.html]()
{% endraw %}
