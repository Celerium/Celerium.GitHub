---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryAllDeploymentProtectionRules.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Deployments
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryAllDeploymentProtectionRules
---
{% raw %}

# Get-GitHubRepositoryAllDeploymentProtectionRules

## SYNOPSIS

Get all deployment protection rules for an environment

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryAllDeploymentProtectionRules [-Owner] <string> [-Repo] <string>
 [-EnvironmentName] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryAllDeploymentProtectionRules

## DESCRIPTION

The Get-GitHubRepositoryAllDeploymentProtectionRules cmdlet invokes the GET method of the /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules endpoint (Get all deployment protection rules for an environment)

Gets all custom deployment protection rules that are enabled for an environment.
Anyone with read access to the repository can use this endpoint.
For more information about environments, see "Using environments for deployment (https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment)."

For more information about the app that is providing this custom deployment rule, see the documentation for the 'GET /apps/{app_slug}' endpoint (https://docs.github.com/rest/apps/apps#get-an-app).

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

Endpoint: GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/get-all-deployment-protection-rules
Category: deployments / protection-rules


## RELATED LINKS

- [](https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-all-deployment-protection-rules-for-an-environment
https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryAllDeploymentProtectionRules.html)
- [https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-all-deployment-protection-rules-for-an-environment
https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryAllDeploymentProtectionRules.html]()
{% endraw %}
