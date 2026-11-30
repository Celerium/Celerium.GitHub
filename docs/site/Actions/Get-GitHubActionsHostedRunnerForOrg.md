---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsHostedRunnerForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsHostedRunnerForOrg
---
{% raw %}

# Get-GitHubActionsHostedRunnerForOrg

## SYNOPSIS

Get a GitHub-hosted runner for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsHostedRunnerForOrg [-Org] <string> [-HostedRunnerId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsHostedRunnerForOrg

## DESCRIPTION

The Get-GitHubActionsHostedRunnerForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/hosted-runners/{hosted_runner_id} endpoint (Get a GitHub-hosted runner for an organization)

Gets a GitHub-hosted runner configured in an organization.

OAuth app tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/actions/hosted-runners/{hosted_runner_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsHostedRunnerForOrg -Org 'github' -HostedRunnerId 1
```

Invokes GET /orgs/{org}/actions/hosted-runners/{hosted_runner_id}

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: actions/get-hosted-runner-for-org
Category: actions / hosted-runners


## RELATED LINKS

- [](https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-a-github-hosted-runner-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsHostedRunnerForOrg.html)
- [https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-a-github-hosted-runner-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsHostedRunnerForOrg.html]()
{% endraw %}
