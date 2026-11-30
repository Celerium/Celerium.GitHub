---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallation.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Get-GitHubAppInstallation
---
{% raw %}

# Get-GitHubAppInstallation

## SYNOPSIS

Get an installation for the authenticated app

## SYNTAX

### __AllParameterSets

```
Get-GitHubAppInstallation [-InstallationId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAppInstallation

## DESCRIPTION

The Get-GitHubAppInstallation cmdlet invokes the GET method of the /app/installations/{installation_id} endpoint (Get an installation for the authenticated app)

Enables an authenticated GitHub App to find an installation's information using the installation id.

You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

Endpoint: GET /app/installations/{installation_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAppInstallation -InstallationId 1
```

Invokes GET /app/installations/{installation_id}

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

### -InstallationId

The unique identifier of the installation.

Path parameter [ installation_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: apps/get-installation
Category: apps / apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-installation-for-the-authenticated-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallation.html)
- [https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-installation-for-the-authenticated-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallation.html]()
{% endraw %}
