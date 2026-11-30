---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityMarkThreadAsDone.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Remove-GitHubActivityMarkThreadAsDone
---
{% raw %}

# Remove-GitHubActivityMarkThreadAsDone

## SYNOPSIS

Mark a thread as done

## SYNTAX

### __AllParameterSets

```
Remove-GitHubActivityMarkThreadAsDone [-ThreadId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveActivityMarkThreadAsDone

## DESCRIPTION

The Remove-GitHubActivityMarkThreadAsDone cmdlet invokes the DELETE method of the /notifications/threads/{thread_id} endpoint (Mark a thread as done)

Marks a thread as "done." Marking a thread as "done" is equivalent to marking a notification in your notification inbox on GitHub as done: https://github.com/notifications.

Endpoint: DELETE /notifications/threads/{thread_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubActivityMarkThreadAsDone -ThreadId 1
```

Invokes DELETE /notifications/threads/{thread_id}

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

OperationId: activity/mark-thread-as-done
Category: activity / notifications
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-a-thread-as-done
https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityMarkThreadAsDone.html)
- [https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-a-thread-as-done
https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityMarkThreadAsDone.html]()
{% endraw %}
