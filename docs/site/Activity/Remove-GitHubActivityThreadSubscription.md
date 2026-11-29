---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityThreadSubscription.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Remove-GitHubActivityThreadSubscription
---
{% raw %}

# Remove-GitHubActivityThreadSubscription

## SYNOPSIS

Delete a thread subscription

## SYNTAX

### __AllParameterSets

```
Remove-GitHubActivityThreadSubscription [-ThreadId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveActivityThreadSubscription

## DESCRIPTION

The Remove-GitHubActivityThreadSubscription cmdlet invokes the DELETE method of the /notifications/threads/{thread_id}/subscription endpoint (Delete a thread subscription)

Mutes all future notifications for a conversation until you comment on the thread or get an @mention.
If you are watching the repository of the thread, you will still receive notifications.
To ignore future notifications for a repository you are watching, use the Set a thread subscription (https://docs.github.com/rest/activity/notifications#set-a-thread-subscription) endpoint and set 'ignore' to 'true'.

Endpoint: DELETE /notifications/threads/{thread_id}/subscription
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubActivityThreadSubscription -ThreadId 1
```

Invokes DELETE /notifications/threads/{thread_id}/subscription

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

OperationId: activity/delete-thread-subscription
Category: activity / notifications
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#delete-a-thread-subscription
https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityThreadSubscription.html)
- [https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#delete-a-thread-subscription
https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityThreadSubscription.html]()
{% endraw %}
