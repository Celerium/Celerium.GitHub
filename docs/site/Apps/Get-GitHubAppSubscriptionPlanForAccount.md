---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppSubscriptionPlanForAccount.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Apps
PlatyPS schema version: 2024-05-01
title: Get-GitHubAppSubscriptionPlanForAccount
---
{% raw %}

# Get-GitHubAppSubscriptionPlanForAccount

## SYNOPSIS

Get a subscription plan for an account

## SYNTAX

### __AllParameterSets

```
Get-GitHubAppSubscriptionPlanForAccount [-AccountId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHAppSubscriptionPlanForAccount

## DESCRIPTION

The Get-GitHubAppSubscriptionPlanForAccount cmdlet invokes the GET method of the /marketplace_listing/accounts/{account_id} endpoint (Get a subscription plan for an account)

Shows whether the user or organization account actively subscribes to a plan listed by the authenticated GitHub App.
When someone submits a plan change that won't be processed until the end of their billing cycle, you will also see the upcoming pending change.

GitHub Apps must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.
OAuth apps must use basic authentication (https://docs.github.com/rest/authentication/authenticating-to-the-rest-api#using-basic-authentication) with their client ID and client secret to access this endpoint.

Endpoint: GET /marketplace_listing/accounts/{account_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubAppSubscriptionPlanForAccount -AccountId 1
```

Invokes GET /marketplace_listing/accounts/{account_id}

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

### -AccountId

account_id parameter

Path parameter [ account_id ]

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

OperationId: apps/get-subscription-plan-for-account
Category: apps / marketplace
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#get-a-subscription-plan-for-an-account
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppSubscriptionPlanForAccount.html)
- [https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#get-a-subscription-plan-for-an-account
https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppSubscriptionPlanForAccount.html]()
{% endraw %}
