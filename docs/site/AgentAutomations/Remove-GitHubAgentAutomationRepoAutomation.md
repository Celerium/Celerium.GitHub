---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Remove-GitHubAgentAutomationRepoAutomation.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: AgentAutomations
PlatyPS schema version: 2024-05-01
title: Remove-GitHubAgentAutomationRepoAutomation
---
{% raw %}

# Remove-GitHubAgentAutomationRepoAutomation

## SYNOPSIS

Delete an automation

## SYNTAX

### __AllParameterSets

```
Remove-GitHubAgentAutomationRepoAutomation [-Owner] <string> [-Repo] <string>
 [-AutomationId] <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveAgentAutomationRepoAutomation

## DESCRIPTION

The Remove-GitHubAgentAutomationRepoAutomation cmdlet invokes the DELETE method of the /agents/repos/{owner}/{repo}/automations/{automation_id} endpoint (Delete an automation)

[!NOTE]
This endpoint is in public preview and is subject to change.

Deletes an automation in a repository.
The automation must be a personal
automation belonging to you or a shared automation.
Data dedicated to the automation is also deleted when present and may remain
recoverable for a limited period according to the configured retention policy.

GitHub App installation access tokens can delete shared automations.
The installation must belong to the repository owner and the token must have
"Agent tasks" repository permissions (write).
Personal automations require a user token.

To call this endpoint, you must have write access to the repository and the
"Allow automations" setting must be enabled for the repository.

To call this endpoint, OAuth app tokens and personal access tokens (classic)
need the 'repo' scope.

Fine-grained access tokens for "Delete an automation"

This endpoint works with the following fine-grained token types:

- GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
- GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
- Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

The fine-grained token must have the following permission set:

- "Agent tasks" repository permissions (write)

Endpoint: DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}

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

### -AutomationId

The unique identifier of the automation.

Path parameter [ automation_id ]

```yaml
Type: System.String
DefaultValue: ''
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

The name of the repository.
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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: agent-automations/delete-repo-automation
Category: agent-automations / agent-automations


## RELATED LINKS

- [](https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#delete-an-automation
https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Remove-GitHubAgentAutomationRepoAutomation.html)
- [https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#delete-an-automation
https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Remove-GitHubAgentAutomationRepoAutomation.html]()
{% endraw %}
