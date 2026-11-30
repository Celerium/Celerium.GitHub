---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppInstallationAccessToken.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: New-GitHubAppInstallationAccessToken
---
{% raw %}

# New-GitHubAppInstallationAccessToken

## SYNOPSIS

Create an installation access token for an app

## SYNTAX

### __AllParameterSets

```
New-GitHubAppInstallationAccessToken [-InstallationId] <long> [-Repositories <string[]>]
 [-RepositoryIds <long[]>] [-Permissions <Object>] [-Body <Object>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewAppInstallationAccessToken

## DESCRIPTION

The New-GitHubAppInstallationAccessToken cmdlet invokes the POST method of the /app/installations/{installation_id}/access_tokens endpoint (Create an installation access token for an app)

Creates an installation access token that enables a GitHub App to make authenticated API requests for the app's installation on an organization or individual account.
Installation tokens expire one hour from the time you create them.
Using an expired token produces a status code of '401 - Unauthorized', and requires creating a new installation token.
By default the installation token has access to all repositories that the installation can access.
[!NOTE]
Starting April 27, 2026, GitHub began a staged rollout of a stateless format ('ghs_APPID_JWT') to all newly minted GitHub App installation tokens, making them more performant and improving the reliability of our API surface.
If your application expects or relies on installation tokens being exactly 40 characters long, it may not handle this new token format correctly.
You can now validate your apps and workflows using a temporary request header that lets you enable the token format on demand.
For more information about the temporary header, see the GitHub blog (https://github.blog/changelog/2026-05-15-github-app-installation-tokens-per-request-override-header).

Optionally, you can use the 'repositories' or 'repository_ids' body parameters to specify individual repositories that the installation access token can access.
If you don't use 'repositories' or 'repository_ids' to grant access to specific repositories, the installation access token will have access to all repositories that the installation was granted access to.
The installation access token cannot be granted access to repositories that the installation was not granted access to.
Up to 500 repositories can be listed in this manner.

Optionally, use the 'permissions' body parameter to specify the permissions that the installation access token should have.
If 'permissions' is not specified, the installation access token will have all of the permissions that were granted to the app.
The installation access token cannot be granted permissions that the app was not granted.

You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

Endpoint: POST /app/installations/{installation_id}/access_tokens
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubAppInstallationAccessToken -InstallationId 1
```

Invokes POST /app/installations/{installation_id}/access_tokens

### EXAMPLE 2

```powershell
New-GitHubAppInstallationAccessToken -InstallationId 1 -Body @{ repositories = 'value1', 'value2' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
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

### -Permissions

The permissions granted to the fine-grained access token.

```yaml
Type: System.Object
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

### -Repositories

List of repository names that the token should have access to

```yaml
Type: System.String[]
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

### -RepositoryIds

List of repository IDs that the token should have access to

Body property [ repository_ids ]

```yaml
Type: System.Int64[]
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

OperationId: apps/create-installation-access-token
Category: apps / apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-an-installation-access-token-for-an-app
https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppInstallationAccessToken.html)
- [https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-an-installation-access-token-for-an-app
https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppInstallationAccessToken.html]()
{% endraw %}
