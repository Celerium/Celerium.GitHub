---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityThreadSubscriptionForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Get-GitHubActivityThreadSubscriptionForAuthenticatedUser
---
{% raw %}

# Get-GitHubActivityThreadSubscriptionForAuthenticatedUser

## SYNOPSIS

Get a thread subscription for the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubActivityThreadSubscriptionForAuthenticatedUser [-ThreadId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActivityThreadSubscriptionForAuthenticatedUser

## DESCRIPTION

The Get-GitHubActivityThreadSubscriptionForAuthenticatedUser cmdlet invokes the GET method of the /notifications/threads/{thread_id}/subscription endpoint (Get a thread subscription for the authenticated user)

This checks to see if the current user is subscribed to a thread.
You can also get a repository subscription (https://docs.github.com/rest/activity/watching#get-a-repository-subscription).

Note that subscriptions are only generated if a user is participating in a conversation--for example, they've replied to the thread, were @mentioned, or manually subscribe to a thread.

Endpoint: GET /notifications/threads/{thread_id}/subscription
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActivityThreadSubscriptionForAuthenticatedUser -ThreadId 1
```

Invokes GET /notifications/threads/{thread_id}/subscription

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

### -ThreadId

The unique identifier of the notification thread.
This corresponds to the value returned in the 'id' field when you retrieve notifications (for example with the 'GET /notifications' operation (https://docs.github.com/rest/activity/notifications#list-notifications-for-the-authenticated-user)).

Path parameter [ thread_id ]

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

OperationId: activity/get-thread-subscription-for-authenticated-user
Category: activity / notifications
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#get-a-thread-subscription-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityThreadSubscriptionForAuthenticatedUser.html)
- [https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#get-a-thread-subscription-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityThreadSubscriptionForAuthenticatedUser.html]()
{% endraw %}
