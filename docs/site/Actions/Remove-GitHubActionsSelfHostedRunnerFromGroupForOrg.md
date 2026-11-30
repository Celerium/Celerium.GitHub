---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsSelfHostedRunnerFromGroupForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Remove-GitHubActionsSelfHostedRunnerFromGroupForOrg
---
{% raw %}

# Remove-GitHubActionsSelfHostedRunnerFromGroupForOrg

## SYNOPSIS

Remove a self-hosted runner from a group for an organization

## SYNTAX

### __AllParameterSets

```
Remove-GitHubActionsSelfHostedRunnerFromGroupForOrg [-Org] <string> [-RunnerGroupId] <long>
 [-RunnerId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveActionsSelfHostedRunnerFromGroupForOrg

## DESCRIPTION

The Remove-GitHubActionsSelfHostedRunnerFromGroupForOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id} endpoint (Remove a self-hosted runner from a group for an organization)

Removes a self-hosted runner from a group configured in an organization.
The runner is then returned to the default group.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubActionsSelfHostedRunnerFromGroupForOrg -Org 'github' -RunnerGroupId 1 -RunnerId 1
```

Invokes DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}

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

### -RunnerGroupId

Unique identifier of the self-hosted runner group.

Path parameter [ runner_group_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -RunnerId

Unique identifier of the self-hosted runner.

Path parameter [ runner_id ]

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

OperationId: actions/remove-self-hosted-runner-from-group-for-org
Category: actions / self-hosted-runner-groups


## RELATED LINKS

- [](https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-a-self-hosted-runner-from-a-group-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsSelfHostedRunnerFromGroupForOrg.html)
- [https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-a-self-hosted-runner-from-a-group-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsSelfHostedRunnerFromGroupForOrg.html]()
{% endraw %}
