---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsHostedRunnersGithubOwnedImagesForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsHostedRunnersGithubOwnedImagesForOrg
---
{% raw %}

# Get-GitHubActionsHostedRunnersGithubOwnedImagesForOrg

## SYNOPSIS

Get GitHub-owned images for GitHub-hosted runners in an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsHostedRunnersGithubOwnedImagesForOrg [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsHostedRunnersGithubOwnedImagesForOrg

## DESCRIPTION

The Get-GitHubActionsHostedRunnersGithubOwnedImagesForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/hosted-runners/images/github-owned endpoint (Get GitHub-owned images for GitHub-hosted runners in an organization)

Get the list of GitHub-owned images available for GitHub-hosted runners for an organization.

Endpoint: GET /orgs/{org}/actions/hosted-runners/images/github-owned
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsHostedRunnersGithubOwnedImagesForOrg -Org 'github'
```

Invokes GET /orgs/{org}/actions/hosted-runners/images/github-owned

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

OperationId: actions/get-hosted-runners-github-owned-images-for-org
Category: actions / hosted-runners


## RELATED LINKS

- [](https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-github-owned-images-for-github-hosted-runners-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsHostedRunnersGithubOwnedImagesForOrg.html)
- [https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-github-owned-images-for-github-hosted-runners-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsHostedRunnersGithubOwnedImagesForOrg.html]()
{% endraw %}
