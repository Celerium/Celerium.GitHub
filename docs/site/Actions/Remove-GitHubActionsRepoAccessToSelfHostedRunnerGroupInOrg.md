---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg
---
{% raw %}

# Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg

## SYNOPSIS

Remove repository access to a self-hosted runner group in an organization

## SYNTAX

### __AllParameterSets

```
Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg [-Org] <string> [-RunnerGroupId] <long>
 [-RepositoryId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveActionsRepoAccessToSelfHostedRunnerGroupInOrg

## DESCRIPTION

The Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id} endpoint (Remove repository access to a self-hosted runner group in an organization)

Removes a repository from the list of selected repositories that can access a self-hosted runner group.
The runner group must have 'visibility' set to 'selected'.
For more information, see "Create a self-hosted runner group for an organization (#create-a-self-hosted-runner-group-for-an-organization)."

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg -Org 'github' -RunnerGroupId 1 -RepositoryId 1
```

Invokes DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}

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

### -RepositoryId

The unique identifier of the repository.

Path parameter [ repository_id ]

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

OperationId: actions/remove-repo-access-to-self-hosted-runner-group-in-org
Category: actions / self-hosted-runner-groups


## RELATED LINKS

- [](https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-repository-access-to-a-self-hosted-runner-group-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg.html)
- [https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-repository-access-to-a-self-hosted-runner-group-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg.html]()
{% endraw %}
