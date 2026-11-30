---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppCheckToken.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: New-GitHubAppCheckToken
---
{% raw %}

# New-GitHubAppCheckToken

## SYNOPSIS

Check a token

## SYNTAX

### Default (Default)

```
New-GitHubAppCheckToken [-ClientId] <string> -AccessToken <string> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

### Body

```
New-GitHubAppCheckToken [-ClientId] <string> -Body <Object> [-AccessToken <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewAppCheckToken

## DESCRIPTION

The New-GitHubAppCheckToken cmdlet invokes the POST method of the /applications/{client_id}/token endpoint (Check a token)

OAuth applications and GitHub applications with OAuth authorizations can use this API method for checking OAuth token validity without exceeding the normal rate limits for failed login attempts.
Authentication works differently with this particular endpoint.
Invalid tokens will return '404 NOT FOUND'.

Endpoint: POST /applications/{client_id}/token
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -AccessToken 'e72e16c7e42f292c6912e7710c838347ae178b4a' -Body @{ key = 'value' }
```

Invokes POST /applications/{client_id}/token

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

The access_token of the OAuth or GitHub application.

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

OperationId: apps/check-token
Category: apps / oauth-applications
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#check-a-token
https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppCheckToken.html)
- [https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#check-a-token
https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppCheckToken.html]()
{% endraw %}
