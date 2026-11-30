---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsHostedRunnerForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Set-GitHubActionsHostedRunnerForOrg
---
{% raw %}

# Set-GitHubActionsHostedRunnerForOrg

## SYNOPSIS

Update a GitHub-hosted runner for an organization

## SYNTAX

### __AllParameterSets

```
Set-GitHubActionsHostedRunnerForOrg [-Org] <string> [-HostedRunnerId] <long> [-Name <string>]
 [-RunnerGroupId <long>] [-MaximumRunners <long>] [-EnableStaticIp] [-Size <string>]
 [-ImageSource <string>] [-ImageId <string>] [-ImageVersion <string>] [-ImageGen] [-Body <Object>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActionsHostedRunnerForOrg

## DESCRIPTION

The Set-GitHubActionsHostedRunnerForOrg cmdlet invokes the PATCH method of the /orgs/{org}/actions/hosted-runners/{hosted_runner_id} endpoint (Update a GitHub-hosted runner for an organization)

Updates a GitHub-hosted runner for an organization.
OAuth app tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

Endpoint: PATCH /orgs/{org}/actions/hosted-runners/{hosted_runner_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubActionsHostedRunnerForOrg -Org 'github' -HostedRunnerId 1
```

Invokes PATCH /orgs/{org}/actions/hosted-runners/{hosted_runner_id}

### EXAMPLE 2

```powershell
Set-GitHubActionsHostedRunnerForOrg -Org 'github' -HostedRunnerId 1 -Body @{ name = 'My larger runner' }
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

### -EnableStaticIp

Whether this runner should be updated with a static public IP.
Note limit on account.
To list limits on account, use 'GET actions/hosted-runners/limits'

Body property [ enable_static_ip ]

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

### -HostedRunnerId

Unique identifier of the GitHub-hosted runner.

Path parameter [ hosted_runner_id ]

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

### -ImageGen

Whether to enable image generation for this runner pool.
When enabled, the runner pool is used to build and publish custom runner images.

Body property [ image_gen ]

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

### -ImageId

The unique identifier of the runner image.
To list available images, use 'GET /actions/hosted-runners/images/github-owned', 'GET /actions/hosted-runners/images/partner', or 'GET /actions/hosted-runners/images/custom'.

Body property [ image_id ]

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

### -ImageSource

The source type of the runner image to use.
Must match the source of the image specified by 'image_id'.
Can be one of 'github', 'partner', or 'custom'.

Body property [ image_source ]

Allowed values:
'github', 'partner', 'custom'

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

### -ImageVersion

The version of the runner image to deploy.
This is relevant only for runners using custom images.

Body property [ image_version ]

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

### -MaximumRunners

The maximum amount of runners to scale up to.
Runners will not auto-scale above this number.
Use this setting to limit your cost.

Body property [ maximum_runners ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Name

Name of the runner.
Must be between 1 and 64 characters and may only contain upper and lowercase letters a-z, numbers 0-9, '.', '-', and '_'.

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

### -RunnerGroupId

The existing runner group to add this runner to.

Body property [ runner_group_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Size

The machine size of the runner.
To list available sizes, use 'GET actions/hosted-runners/machine-sizes'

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

OperationId: actions/update-hosted-runner-for-org
Category: actions / hosted-runners


## RELATED LINKS

- [](https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#update-a-github-hosted-runner-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsHostedRunnerForOrg.html)
- [https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#update-a-github-hosted-runner-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsHostedRunnerForOrg.html]()
{% endraw %}
