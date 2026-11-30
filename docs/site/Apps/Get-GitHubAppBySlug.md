---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppBySlug.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Get-GitHubAppBySlug
---
{% raw %}

# Get-GitHubAppBySlug

## SYNOPSIS

Get an app

## SYNTAX

### __AllParameterSets

```
Get-GitHubAppBySlug [-AppSlug] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAppBySlug

## DESCRIPTION

The Get-GitHubAppBySlug cmdlet invokes the GET method of the /apps/{app_slug} endpoint (Get an app)

[!NOTE]
The ':app_slug' is just the URL-friendly name of your GitHub App.
You can find this on the settings page for your GitHub App (e.g., 'https://github.com/settings/apps/:app_slug').

Endpoint: GET /apps/{app_slug}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /apps/{app_slug}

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

### -AppSlug

The app_slug value of the request

Path parameter [ app_slug ]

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

OperationId: apps/get-by-slug
Category: apps / apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppBySlug.html)
- [https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppBySlug.html]()
{% endraw %}
