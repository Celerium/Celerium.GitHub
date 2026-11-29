---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookDelivery.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Get-GitHubAppWebhookDelivery
---
{% raw %}

# Get-GitHubAppWebhookDelivery

## SYNOPSIS

Get a delivery for an app webhook

## SYNTAX

### __AllParameterSets

```
Get-GitHubAppWebhookDelivery [-DeliveryId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAppWebhookDelivery

## DESCRIPTION

The Get-GitHubAppWebhookDelivery cmdlet invokes the GET method of the /app/hook/deliveries/{delivery_id} endpoint (Get a delivery for an app webhook)

Returns a delivery for the webhook configured for a GitHub App.

You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

Endpoint: GET /app/hook/deliveries/{delivery_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAppWebhookDelivery -DeliveryId 1
```

Invokes GET /app/hook/deliveries/{delivery_id}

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

### -DeliveryId

The delivery_id value of the request

Path parameter [ delivery_id ]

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

OperationId: apps/get-webhook-delivery
Category: apps / webhooks
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#get-a-delivery-for-an-app-webhook
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookDelivery.html)
- [https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#get-a-delivery-for-an-app-webhook
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookDelivery.html]()
{% endraw %}
