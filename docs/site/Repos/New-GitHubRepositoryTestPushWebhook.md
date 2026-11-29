---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryTestPushWebhook.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryTestPushWebhook
---
{% raw %}

# New-GitHubRepositoryTestPushWebhook

## SYNOPSIS

Test the push repository webhook

## SYNTAX

### __AllParameterSets

```
New-GitHubRepositoryTestPushWebhook [-Owner] <string> [-Repo] <string> [-HookId] <long>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryTestPushWebhook

## DESCRIPTION

The New-GitHubRepositoryTestPushWebhook cmdlet invokes the POST method of the /repos/{owner}/{repo}/hooks/{hook_id}/tests endpoint (Test the push repository webhook)

This will trigger the hook with the latest push to the current repository if the hook is subscribed to 'push' events.
If the hook is not subscribed to 'push' events, the server will respond with 204 but no test POST will be generated.
[!NOTE]
Previously '/repos/:owner/:repo/hooks/:hook_id/test'

Endpoint: POST /repos/{owner}/{repo}/hooks/{hook_id}/tests
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubRepositoryTestPushWebhook -Owner 'octocat' -Repo 'Hello-World' -HookId 1
```

Invokes POST /repos/{owner}/{repo}/hooks/{hook_id}/tests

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

OperationId: repos/test-push-webhook
Category: repos / webhooks


## RELATED LINKS

- [](https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#test-the-push-repository-webhook
https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryTestPushWebhook.html)
- [https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#test-the-push-repository-webhook
https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryTestPushWebhook.html]()
{% endraw %}
