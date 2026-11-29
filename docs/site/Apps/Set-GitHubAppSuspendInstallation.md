---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Set-GitHubAppSuspendInstallation.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Set-GitHubAppSuspendInstallation
---
{% raw %}

# Set-GitHubAppSuspendInstallation

## SYNOPSIS

Suspend an app installation

## SYNTAX

### __AllParameterSets

```
Set-GitHubAppSuspendInstallation [-InstallationId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetAppSuspendInstallation

## DESCRIPTION

The Set-GitHubAppSuspendInstallation cmdlet invokes the PUT method of the /app/installations/{installation_id}/suspended endpoint (Suspend an app installation)

Suspends a GitHub App on a user, organization, or enterprise account, which blocks the app from accessing the account's resources.
When a GitHub App is suspended, the app's access to the GitHub API or webhook events is blocked for that account.

You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

Endpoint: PUT /app/installations/{installation_id}/suspended
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubAppSuspendInstallation -InstallationId 1
```

Invokes PUT /app/installations/{installation_id}/suspended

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

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: apps/suspend-installation
Category: apps / apps
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#suspend-an-app-installation
https://celerium.github.io/Celerium.GitHub/site/Apps/Set-GitHubAppSuspendInstallation.html)
- [https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#suspend-an-app-installation
https://celerium.github.io/Celerium.GitHub/site/Apps/Set-GitHubAppSuspendInstallation.html]()
{% endraw %}
