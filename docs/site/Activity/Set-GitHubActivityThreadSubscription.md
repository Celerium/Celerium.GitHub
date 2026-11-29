---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Set-GitHubActivityThreadSubscription.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Set-GitHubActivityThreadSubscription
---
{% raw %}

# Set-GitHubActivityThreadSubscription

## SYNOPSIS

Set a thread subscription

## SYNTAX

### __AllParameterSets

```
Set-GitHubActivityThreadSubscription [-ThreadId] <long> [-Ignored] [-Body <Object>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActivityThreadSubscription

## DESCRIPTION

The Set-GitHubActivityThreadSubscription cmdlet invokes the PUT method of the /notifications/threads/{thread_id}/subscription endpoint (Set a thread subscription)

If you are watching a repository, you receive notifications for all threads by default.
Use this endpoint to ignore future notifications for threads until you comment on the thread or get an @mention.

You can also use this endpoint to subscribe to threads that you are currently not receiving notifications for or to subscribed to threads that you have previously ignored.

Unsubscribing from a conversation in a repository that you are not watching is functionally equivalent to the Delete a thread subscription (https://docs.github.com/rest/activity/notifications#delete-a-thread-subscription) endpoint.

Endpoint: PUT /notifications/threads/{thread_id}/subscription
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubActivityThreadSubscription -ThreadId 1
```

Invokes PUT /notifications/threads/{thread_id}/subscription

### EXAMPLE 2

```powershell
Set-GitHubActivityThreadSubscription -ThreadId 1 -Body @{ ignored = $true }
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

### -Ignored

Whether to block all notifications from a thread.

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

OperationId: activity/set-thread-subscription
Category: activity / notifications
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#set-a-thread-subscription
https://celerium.github.io/Celerium.GitHub/site/Activity/Set-GitHubActivityThreadSubscription.html)
- [https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#set-a-thread-subscription
https://celerium.github.io/Celerium.GitHub/site/Activity/Set-GitHubActivityThreadSubscription.html]()
{% endraw %}
