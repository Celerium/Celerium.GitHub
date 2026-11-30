---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotOrganizationCodeReviewRunner.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Set-GitHubCopilotOrganizationCodeReviewRunner
---
{% raw %}

# Set-GitHubCopilotOrganizationCodeReviewRunner

## SYNOPSIS

Set the Copilot code review runner configuration for an organization

## SYNTAX

### Default (Default)

```
Set-GitHubCopilotOrganizationCodeReviewRunner [-Org] <string> -RunnerType <string>
 [-RunnerLabels <string[]>] [-RunnerGroupName <string>] [-AllowRepositoryCustomization]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCopilotOrganizationCodeReviewRunner [-Org] <string> -Body <Object> [-RunnerType <string>]
 [-RunnerLabels <string[]>] [-RunnerGroupName <string>] [-AllowRepositoryCustomization]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCopilotOrganizationCodeReviewRunner

## DESCRIPTION

The Set-GitHubCopilotOrganizationCodeReviewRunner cmdlet invokes the PUT method of the /orgs/{org}/copilot/code-review/runner endpoint (Set the Copilot code review runner configuration for an organization)

Sets the runner configuration that Copilot code review uses for an organization.
After a successful
update, Copilot code review uses its own runner configuration and 'configured_by' is 'code_review'.

A 'labeled' runner requires at least one label in 'runner_labels' or a 'runner_group_name'.
A 'standard'
runner does not accept labels or a runner group.
When 'allow_repository_customization' is omitted, the current
effective value is kept.
The whole request is validated before any change is made, so invalid input does not
change the configuration.

Organization owners can use this endpoint.
OAuth app tokens and personal access tokens (classic) need either the
'manage_billing:copilot' or 'admin:org' scope.
GitHub App tokens and fine-grained personal access tokens are not supported.

Endpoint: PUT /orgs/{org}/copilot/code-review/runner
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCopilotOrganizationCodeReviewRunner -Org 'github' -RunnerType 'standard' -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/copilot/code-review/runner

### EXAMPLE 2

```powershell
Set-GitHubCopilotOrganizationCodeReviewRunner -Org 'github' -Body @{ runner_type = 'standard' }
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

### -AllowRepositoryCustomization

Whether repositories can use their own runner configuration.

Body property [ allow_repository_customization ]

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

### -RunnerGroupName

The runner group for a labeled runner.

Body property [ runner_group_name ]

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

### -RunnerLabels

The runner labels for a labeled runner.

Body property [ runner_labels ]

```yaml
Type: System.String[]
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

### -RunnerType

The type of runner.
'standard' uses GitHub-hosted runners.
'labeled' uses runners that match the labels or runner group.

Required unless -Body is used

Body property [ runner_type ]

Allowed values:
'standard', 'labeled'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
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

OperationId: copilot/set-organization-code-review-runner
Category: copilot / copilot-code-review
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-runner-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotOrganizationCodeReviewRunner.html)
- [https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-runner-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotOrganizationCodeReviewRunner.html]()
{% endraw %}
