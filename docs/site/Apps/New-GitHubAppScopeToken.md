---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppScopeToken.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: New-GitHubAppScopeToken
---
{% raw %}

# New-GitHubAppScopeToken

## SYNOPSIS

Create a scoped access token

## SYNTAX

### Default (Default)

```
New-GitHubAppScopeToken [-ClientId] <string> -AccessToken <string> [-Target <string>]
 [-TargetId <long>] [-Repositories <string[]>] [-RepositoryIds <long[]>] [-Permissions <Object>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubAppScopeToken [-ClientId] <string> -Body <Object> [-AccessToken <string>]
 [-Target <string>] [-TargetId <long>] [-Repositories <string[]>] [-RepositoryIds <long[]>]
 [-Permissions <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewAppScopeToken

## DESCRIPTION

The New-GitHubAppScopeToken cmdlet invokes the POST method of the /applications/{client_id}/token/scoped endpoint (Create a scoped access token)

Use a non-scoped user access token to create a repository-scoped and/or permission-scoped user access token.
You can specify
which repositories the token can access and which permissions are granted to the
token.

Invalid tokens will return '404 NOT FOUND'.

Endpoint: POST /applications/{client_id}/token/scoped
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -AccessToken 'e72e16c7e42f292c6912e7710c838347ae178b4a' -Body @{ key = 'value' }
```

Invokes POST /applications/{client_id}/token/scoped

### EXAMPLE 2

```powershell
' -Body @{ access_token = 'e72e16c7e42f292c6912e7710c838347ae178b4a' }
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

### -AccessToken

The access token used to authenticate to the GitHub API.

Required unless -Body is used

Body property [ access_token ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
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
- Name: Body
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ClientId

The client ID of the GitHub app.

Path parameter [ client_id ]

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

The list of repository names to scope the user access token to.
'repositories' may not be specified if 'repository_ids' is specified.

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

The list of repository IDs to scope the user access token to.
'repository_ids' may not be specified if 'repositories' is specified.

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

### -Target

The name of the user or organization to scope the user access token to.
Required unless 'target_id' is specified.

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

### -TargetId

The ID of the user or organization to scope the user access token to.
Required unless 'target' is specified.

Body property [ target_id ]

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

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: apps/scope-token
Category: apps / apps
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-a-scoped-access-token
https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppScopeToken.html)
- [https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-a-scoped-access-token
https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppScopeToken.html]()
{% endraw %}
