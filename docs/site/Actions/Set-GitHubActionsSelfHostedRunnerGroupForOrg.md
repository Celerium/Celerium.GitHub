---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsSelfHostedRunnerGroupForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Set-GitHubActionsSelfHostedRunnerGroupForOrg
---
{% raw %}

# Set-GitHubActionsSelfHostedRunnerGroupForOrg

## SYNOPSIS

Update a self-hosted runner group for an organization

## SYNTAX

### Default (Default)

```
Set-GitHubActionsSelfHostedRunnerGroupForOrg [-Org] <string> [-RunnerGroupId] <long> -Name <string>
 [-Visibility <string>] [-AllowsPublicRepositories] [-RestrictedToWorkflows]
 [-SelectedWorkflows <string[]>] [-NetworkConfigurationId <string>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

### Body

```
Set-GitHubActionsSelfHostedRunnerGroupForOrg [-Org] <string> [-RunnerGroupId] <long> -Body <Object>
 [-Name <string>] [-Visibility <string>] [-AllowsPublicRepositories] [-RestrictedToWorkflows]
 [-SelectedWorkflows <string[]>] [-NetworkConfigurationId <string>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActionsSelfHostedRunnerGroupForOrg

## DESCRIPTION

The Set-GitHubActionsSelfHostedRunnerGroupForOrg cmdlet invokes the PATCH method of the /orgs/{org}/actions/runner-groups/{runner_group_id} endpoint (Update a self-hosted runner group for an organization)

Updates the 'name' and 'visibility' of a self-hosted runner group in an organization.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: PATCH /orgs/{org}/actions/runner-groups/{runner_group_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubActionsSelfHostedRunnerGroupForOrg -Org 'github' -RunnerGroupId 1 -Name 'Expensive hardware runners' -Body @{ key = 'value' }
```

Invokes PATCH /orgs/{org}/actions/runner-groups/{runner_group_id}

### EXAMPLE 2

```powershell
Set-GitHubActionsSelfHostedRunnerGroupForOrg -Org 'github' -RunnerGroupId 1 -Body @{ name = 'Expensive hardware runners' }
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

### -AllowsPublicRepositories

Whether the runner group can be used by 'public' repositories.

Body property [ allows_public_repositories ]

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

### -Name

Name of the runner group.

Required unless -Body is used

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

### -NetworkConfigurationId

The identifier of a hosted compute network configuration.

Body property [ network_configuration_id ]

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

### -RestrictedToWorkflows

If 'true', the runner group will be restricted to running only the workflows specified in the 'selected_workflows' array.

Body property [ restricted_to_workflows ]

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

### -SelectedWorkflows

List of workflows the runner group should be allowed to run.
This setting will be ignored unless 'restricted_to_workflows' is set to 'true'.

Body property [ selected_workflows ]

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

### -Visibility

Visibility of a runner group.
You can select all repositories, select individual repositories, or all private repositories.

Allowed values:
'selected', 'all', 'private'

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: actions/update-self-hosted-runner-group-for-org
Category: actions / self-hosted-runner-groups


## RELATED LINKS

- [](https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#update-a-self-hosted-runner-group-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsSelfHostedRunnerGroupForOrg.html)
- [https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#update-a-self-hosted-runner-group-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsSelfHostedRunnerGroupForOrg.html]()
{% endraw %}
