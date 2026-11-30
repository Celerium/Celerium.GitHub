---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pages/New-GitHubRepositoryPagesDeployment.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pages
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryPagesDeployment
---
{% raw %}

# New-GitHubRepositoryPagesDeployment

## SYNOPSIS

Create a GitHub Pages deployment

## SYNTAX

### Default (Default)

```
New-GitHubRepositoryPagesDeployment [-Owner] <string> [-Repo] <string> -PagesBuildVersion <string>
 -OidcToken <string> [-ArtifactId <double>] [-ArtifactUrl <string>] [-Environment <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubRepositoryPagesDeployment [-Owner] <string> [-Repo] <string> -Body <Object>
 [-PagesBuildVersion <string>] [-OidcToken <string>] [-ArtifactId <double>] [-ArtifactUrl <string>]
 [-Environment <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryPagesDeployment

## DESCRIPTION

The New-GitHubRepositoryPagesDeployment cmdlet invokes the POST method of the /repos/{owner}/{repo}/pages/deployments endpoint (Create a GitHub Pages deployment)

Create a GitHub Pages deployment for a repository.

The authenticated user must have write permission to the repository.

Endpoint: POST /repos/{owner}/{repo}/pages/deployments
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/pages/deployments

### EXAMPLE 2

```powershell
New-GitHubRepositoryPagesDeployment -Owner 'octocat' -Repo 'Hello-World' -Body @{ pages_build_version = '4fd754f7e594640989b406850d0bc8f06a121251' }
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

### -ArtifactId

The ID of an artifact that contains the .zip or .tar of static assets to deploy.
The artifact belongs to the repository.
Either 'artifact_id' or 'artifact_url' are required.

Body property [ artifact_id ]

```yaml
Type: System.Double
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

### -ArtifactUrl

The URL of an artifact that contains the .zip or .tar of static assets to deploy.
The artifact belongs to the repository.
Either 'artifact_id' or 'artifact_url' are required.

Body property [ artifact_url ]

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

### -Environment

The target environment for this GitHub Pages deployment.

Default value: github-pages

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

### -OidcToken

The OIDC token issued by GitHub Actions certifying the origin of the deployment.

Required unless -Body is used

Body property [ oidc_token ]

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

### -PagesBuildVersion

A unique string that represents the version of the build for this deployment.

Required unless -Body is used

Body property [ pages_build_version ]

Default value: GITHUB_SHA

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

OperationId: repos/create-pages-deployment
Category: pages / pages


## RELATED LINKS

- [](https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-github-pages-deployment
https://celerium.github.io/Celerium.GitHub/site/Pages/New-GitHubRepositoryPagesDeployment.html)
- [https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-github-pages-deployment
https://celerium.github.io/Celerium.GitHub/site/Pages/New-GitHubRepositoryPagesDeployment.html]()
{% endraw %}
