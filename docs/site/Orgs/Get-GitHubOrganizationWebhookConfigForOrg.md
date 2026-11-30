---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationWebhookConfigForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationWebhookConfigForOrg
---
{% raw %}

# Get-GitHubOrganizationWebhookConfigForOrg

## SYNOPSIS

Get a webhook configuration for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationWebhookConfigForOrg [-Org] <string> [-HookId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationWebhookConfigForOrg

## DESCRIPTION

The Get-GitHubOrganizationWebhookConfigForOrg cmdlet invokes the GET method of the /orgs/{org}/hooks/{hook_id}/config endpoint (Get a webhook configuration for an organization)

Returns the webhook configuration for an organization.
To get more information about the webhook, including the 'active' state and 'events', use "Get an organization webhook (/rest/orgs/webhooks#get-an-organization-webhook)."

You must be an organization owner to use this endpoint.

OAuth app tokens and personal access tokens (classic) need 'admin:org_hook' scope.
OAuth apps cannot list, view, or edit
webhooks that they did not create and users cannot list, view, or edit webhooks that were created by OAuth apps.

Endpoint: GET /orgs/{org}/hooks/{hook_id}/config
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationWebhookConfigForOrg -Org 'github' -HookId 1
```

Invokes GET /orgs/{org}/hooks/{hook_id}/config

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
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: orgs/get-webhook-config-for-org
Category: orgs / webhooks


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationWebhookConfigForOrg.html)
- [https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationWebhookConfigForOrg.html]()
{% endraw %}
