---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryWebhookConfigForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Set-GitHubRepositoryWebhookConfigForRepo
---
{% raw %}

# Set-GitHubRepositoryWebhookConfigForRepo

## SYNOPSIS

Update a webhook configuration for a repository

## SYNTAX

### __AllParameterSets

```
Set-GitHubRepositoryWebhookConfigForRepo [-Owner] <string> [-Repo] <string> [-HookId] <long>
 [-Url <string>] [-BodyContentType <string>] [-Secret <string>] [-InsecureSsl <Object>]
 [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetRepositoryWebhookConfigForRepo

## DESCRIPTION

The Set-GitHubRepositoryWebhookConfigForRepo cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/hooks/{hook_id}/config endpoint (Update a webhook configuration for a repository)

Updates the webhook configuration for a repository.
To update more information about the webhook, including the 'active' state and 'events', use "Update a repository webhook (/rest/webhooks/repos#update-a-repository-webhook)."

OAuth app tokens and personal access tokens (classic) need the 'write:repo_hook' or 'repo' scope to use this endpoint.

Endpoint: PATCH /repos/{owner}/{repo}/hooks/{hook_id}/config
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubRepositoryWebhookConfigForRepo -Owner 'octocat' -Repo 'Hello-World' -HookId 1
```

Invokes PATCH /repos/{owner}/{repo}/hooks/{hook_id}/config

### EXAMPLE 2

```powershell
Set-GitHubRepositoryWebhookConfigForRepo -Owner 'octocat' -Repo 'Hello-World' -HookId 1 -Body @{ url = 'https://example.com/webhook' }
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

### -BodyContentType

The media type used to serialize the payloads.
Supported values include 'json' and 'form'.
The default is 'form'.

Body property [ content_type ]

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

### -HookId

The unique identifier of the hook.
You can find this value in the 'X-GitHub-Hook-ID' header of a webhook delivery.

Path parameter [ hook_id ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -InsecureSsl

Determines whether the SSL certificate of the host for 'url' will be verified when delivering payloads.
Supported values include '0' (verification is performed) and '1' (verification is not performed).
The default is '0'.
We strongly recommend not setting this to '1' as you are subject to man-in-the-middle and other attacks.

Body property [ insecure_ssl ]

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

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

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

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Secret

If provided, the 'secret' will be used as the 'key' to generate the HMAC hex digest value for delivery signature headers (https://docs.github.com/webhooks/event-payloads/#delivery-headers).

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

### -Url

The URL to which the payloads will be delivered.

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/update-webhook-config-for-repo
Category: repos / webhooks


## RELATED LINKS

- [](https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryWebhookConfigForRepo.html)
- [https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryWebhookConfigForRepo.html]()
{% endraw %}
