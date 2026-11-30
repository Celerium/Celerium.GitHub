---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesDeployment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pages
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryPagesDeployment
---
{% raw %}

# Get-GitHubRepositoryPagesDeployment

## SYNOPSIS

Get the status of a GitHub Pages deployment

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryPagesDeployment [-Owner] <string> [-Repo] <string> [-PagesDeploymentId] <Object>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryPagesDeployment

## DESCRIPTION

The Get-GitHubRepositoryPagesDeployment cmdlet invokes the GET method of the /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id} endpoint (Get the status of a GitHub Pages deployment)

Gets the current status of a GitHub Pages deployment.

The authenticated user must have read permission for the GitHub Pages site.

Endpoint: GET /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryPagesDeployment -Owner 'octocat' -Repo 'Hello-World' -PagesDeploymentId @{ key = 'value' }
```

Invokes GET /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}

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

### -PagesDeploymentId

The ID of the Pages deployment.
You can also give the commit SHA of the deployment.

Path parameter [ pages_deployment_id ]

```yaml
Type: System.Object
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

### System.Object

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/get-pages-deployment
Category: pages / pages


## RELATED LINKS

- [](https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-the-status-of-a-github-pages-deployment
https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesDeployment.html)
- [https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-the-status-of-a-github-pages-deployment
https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesDeployment.html]()
{% endraw %}
