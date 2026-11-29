---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookDeliveries.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Get-GitHubAppWebhookDeliveries
---
{% raw %}

# Get-GitHubAppWebhookDeliveries

## SYNOPSIS

List deliveries for an app webhook

## SYNTAX

### __AllParameterSets

```
Get-GitHubAppWebhookDeliveries [-PerPage <long>] [-Cursor <string>] [-Status <string>] [-AllResults]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAppWebhookDeliveries

## DESCRIPTION

The Get-GitHubAppWebhookDeliveries cmdlet invokes the GET method of the /app/hook/deliveries endpoint (List deliveries for an app webhook)

Returns a list of webhook deliveries for the webhook configured for a GitHub App.

You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

Endpoint: GET /app/hook/deliveries
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAppWebhookDeliveries
```

Invokes GET /app/hook/deliveries

### EXAMPLE 2

```powershell
Get-GitHubAppWebhookDeliveries -AllResults
```

Returns the items of every page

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

### -AllResults

Follows the pagination links & returns the items of every page.
100 items are requested per page unless the per page parameter is used

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -Cursor

Used for pagination: the starting delivery from which the page of deliveries is fetched.
Refer to the 'link' header for the next and previous page cursors.

Query parameter [ cursor ]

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

### -PerPage

The number of results per page (max 100).
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ per_page ]

Default value: 30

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

### -Status

Returns webhook deliveries filtered by delivery outcome classification based on 'status_code' range.
A 'status' of 'success' returns deliveries with a 'status_code' in the 200-399 range (inclusive).
A 'status' of 'failure' returns deliveries with a 'status_code' in the 400-599 range (inclusive).

Query parameter [ status ]

Allowed values:
'success', 'failure'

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

OperationId: apps/list-webhook-deliveries
Category: apps / webhooks
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#list-deliveries-for-an-app-webhook
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookDeliveries.html)
- [https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#list-deliveries-for-an-app-webhook
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookDeliveries.html]()
{% endraw %}
