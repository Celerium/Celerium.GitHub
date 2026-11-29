---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppRevokeInstallationAccessToken.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Remove-GitHubAppRevokeInstallationAccessToken
---
{% raw %}

# Remove-GitHubAppRevokeInstallationAccessToken

## SYNOPSIS

Revoke an installation access token

## SYNTAX

### __AllParameterSets

```
Remove-GitHubAppRevokeInstallationAccessToken [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveAppRevokeInstallationAccessToken

## DESCRIPTION

The Remove-GitHubAppRevokeInstallationAccessToken cmdlet invokes the DELETE method of the /installation/token endpoint (Revoke an installation access token)

Revokes the installation token you're using to authenticate as an installation and access this endpoint.

Once an installation token is revoked, the token is invalidated and cannot be used.
Other endpoints that require the revoked installation token must have a new installation token to work.
You can create a new token using the "Create an installation access token for an app (https://docs.github.com/rest/apps/apps#create-an-installation-access-token-for-an-app)" endpoint.

Endpoint: DELETE /installation/token
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubAppRevokeInstallationAccessToken
```

Invokes DELETE /installation/token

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: apps/revoke-installation-access-token
Category: apps / installations


## RELATED LINKS

- [](https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#revoke-an-installation-access-token
https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppRevokeInstallationAccessToken.html)
- [https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#revoke-an-installation-access-token
https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppRevokeInstallationAccessToken.html]()
{% endraw %}
