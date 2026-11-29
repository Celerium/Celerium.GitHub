---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeploymentStatus.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Deployments
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryDeploymentStatus
---
{% raw %}

# Get-GitHubRepositoryDeploymentStatus

## SYNOPSIS

Get a deployment status

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryDeploymentStatus [-Owner] <string> [-Repo] <string> [-DeploymentId] <long>
 [-StatusId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryDeploymentStatus

## DESCRIPTION

The Get-GitHubRepositoryDeploymentStatus cmdlet invokes the GET method of the /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id} endpoint (Get a deployment status)

Users with pull access can view a deployment status for a deployment:

Endpoint: GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryDeploymentStatus -Owner 'octocat' -Repo 'Hello-World' -DeploymentId 1 -StatusId 1
```

Invokes GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}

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

### -DeploymentId

deployment_id parameter

Path parameter [ deployment_id ]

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

### -StatusId

The status_id value of the request

Path parameter [ status_id ]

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

OperationId: repos/get-deployment-status
Category: deployments / statuses


## RELATED LINKS

- [](https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#get-a-deployment-status
https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeploymentStatus.html)
- [https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#get-a-deployment-status
https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeploymentStatus.html]()
{% endraw %}
