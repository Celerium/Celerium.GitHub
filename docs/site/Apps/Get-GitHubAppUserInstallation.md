---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppUserInstallation.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Get-GitHubAppUserInstallation
---
{% raw %}

# Get-GitHubAppUserInstallation

## SYNOPSIS

Get a user installation for the authenticated app

## SYNTAX

### __AllParameterSets

```
Get-GitHubAppUserInstallation [-Username] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAppUserInstallation

## DESCRIPTION

The Get-GitHubAppUserInstallation cmdlet invokes the GET method of the /users/{username}/installation endpoint (Get a user installation for the authenticated app)

Enables an authenticated GitHub App to find the user's installation information.

You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

Endpoint: GET /users/{username}/installation
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAppUserInstallation -Username 'octocat'
```

Invokes GET /users/{username}/installation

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

OperationId: apps/get-user-installation
Category: apps / apps
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-a-user-installation-for-the-authenticated-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppUserInstallation.html)
- [https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-a-user-installation-for-the-authenticated-app
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppUserInstallation.html]()
{% endraw %}
