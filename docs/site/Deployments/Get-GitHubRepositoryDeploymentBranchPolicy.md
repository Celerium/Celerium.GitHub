---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeploymentBranchPolicy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Deployments
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryDeploymentBranchPolicy
---
{% raw %}

# Get-GitHubRepositoryDeploymentBranchPolicy

## SYNOPSIS

Get a deployment branch policy

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryDeploymentBranchPolicy [-Owner] <string> [-Repo] <string>
 [-EnvironmentName] <string> [-BranchPolicyId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryDeploymentBranchPolicy

## DESCRIPTION

The Get-GitHubRepositoryDeploymentBranchPolicy cmdlet invokes the GET method of the /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id} endpoint (Get a deployment branch policy)

Gets a deployment branch or tag policy for an environment.

Anyone with read access to the repository can use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

Endpoint: GET /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -BranchPolicyId 1
```

Invokes GET /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}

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

### -BranchPolicyId

The unique identifier of the branch policy.

Path parameter [ branch_policy_id ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EnvironmentName

The name of the environment.
The name must be URL encoded.
For example, any slashes in the name must be replaced with '%2F'.

Path parameter [ environment_name ]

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

OperationId: repos/get-deployment-branch-policy
Category: deployments / branch-policies


## RELATED LINKS

- [](https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#get-a-deployment-branch-policy
https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeploymentBranchPolicy.html)
- [https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#get-a-deployment-branch-policy
https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeploymentBranchPolicy.html]()
{% endraw %}
