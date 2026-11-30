---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryWebhookConfigForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryWebhookConfigForRepo
---
{% raw %}

# Get-GitHubRepositoryWebhookConfigForRepo

## SYNOPSIS

Get a webhook configuration for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryWebhookConfigForRepo [-Owner] <string> [-Repo] <string> [-HookId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryWebhookConfigForRepo

## DESCRIPTION

The Get-GitHubRepositoryWebhookConfigForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/hooks/{hook_id}/config endpoint (Get a webhook configuration for a repository)

Returns the webhook configuration for a repository.
To get more information about the webhook, including the 'active' state and 'events', use "Get a repository webhook (/rest/webhooks/repos#get-a-repository-webhook)."

OAuth app tokens and personal access tokens (classic) need the 'read:repo_hook' or 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/hooks/{hook_id}/config
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryWebhookConfigForRepo -Owner 'octocat' -Repo 'Hello-World' -HookId 1
```

Invokes GET /repos/{owner}/{repo}/hooks/{hook_id}/config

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

OperationId: repos/get-webhook-config-for-repo
Category: repos / webhooks


## RELATED LINKS

- [](https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryWebhookConfigForRepo.html)
- [https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryWebhookConfigForRepo.html]()
{% endraw %}
