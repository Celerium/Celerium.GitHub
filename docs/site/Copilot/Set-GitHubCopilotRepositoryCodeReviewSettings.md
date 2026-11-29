---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotRepositoryCodeReviewSettings.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Set-GitHubCopilotRepositoryCodeReviewSettings
---
{% raw %}

# Set-GitHubCopilotRepositoryCodeReviewSettings

## SYNOPSIS

Update Copilot code review settings for a repository

## SYNTAX

### __AllParameterSets

```
Set-GitHubCopilotRepositoryCodeReviewSettings [-Owner] <string> [-Repo] <string>
 [-ReviewEffort <string>] [-SeverityFilter <string>] [-CustomInstructionsEnabled] [-McpEnabled]
 [-CrossRepoContextEnabled] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCopilotRepositoryCodeReviewSettings

## DESCRIPTION

The Set-GitHubCopilotRepositoryCodeReviewSettings cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/copilot/code-review/settings endpoint (Update Copilot code review settings for a repository)

Updates the Copilot code review settings for a repository.
These settings tune how Copilot code review
reviews pull requests in the repository.
They do not enable Copilot code review, and they can be stored
while an enterprise or organization policy disables Copilot code review.

Omitted settings are not changed.
Set 'review_effort' to 'inherit' to clear the repository's review effort
so it inherits the effort from the organization, the enterprise, or GitHub's default.
The whole request is
validated before any change is made, so invalid input does not change any setting.
Changes use the same
audit logging and telemetry as the repository settings page.

Repository administrators can use this endpoint.
OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: PATCH /repos/{owner}/{repo}/copilot/code-review/settings
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCopilotRepositoryCodeReviewSettings -Owner 'octocat' -Repo 'Hello-World'
```

Invokes PATCH /repos/{owner}/{repo}/copilot/code-review/settings

### EXAMPLE 2

```powershell
Set-GitHubCopilotRepositoryCodeReviewSettings -Owner 'octocat' -Repo 'Hello-World' -Body @{ review_effort = 'balanced' }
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

### -CrossRepoContextEnabled

Whether reviews can use public repository search.
Can only be set when the public repository search setting is available for the repository.

Body property [ cross_repo_context_enabled ]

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

### -CustomInstructionsEnabled

Whether reviews use the repository's custom instructions.

Body property [ custom_instructions_enabled ]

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

### -McpEnabled

Whether reviews can use MCP servers.

Body property [ mcp_enabled ]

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

### -ReviewEffort

The review effort for the repository.
Use 'inherit' to clear the repository's value.
Only efforts listed in the settings' 'available_review_efforts' are accepted, and a rejected effort's error message lists them.
For more information, see Review effort level (https://docs.github.com/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review#review-effort-level).

Body property [ review_effort ]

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

### -SeverityFilter

Which review comment severities Copilot code review leaves out.
Can only be set when the severity filter is available for the repository.

Body property [ severity_filter ]

Allowed values:
'no_filter', 'low', 'low_and_medium'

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

OperationId: copilot/update-repository-code-review-settings
Category: copilot / copilot-code-review


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#update-copilot-code-review-settings-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotRepositoryCodeReviewSettings.html)
- [https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#update-copilot-code-review-settings-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotRepositoryCodeReviewSettings.html]()
{% endraw %}
