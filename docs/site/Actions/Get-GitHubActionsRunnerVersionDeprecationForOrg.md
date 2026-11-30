---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsRunnerVersionDeprecationForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsRunnerVersionDeprecationForOrg
---
{% raw %}

# Get-GitHubActionsRunnerVersionDeprecationForOrg

## SYNOPSIS

Get runner version end-of-life schedule for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsRunnerVersionDeprecationForOrg [-Org] <string> [-Version] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsRunnerVersionDeprecationForOrg

## DESCRIPTION

The Get-GitHubActionsRunnerVersionDeprecationForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/runners/deprecations/{version} endpoint (Get runner version end-of-life schedule for an organization)

Gets the end-of-life schedule for a specific runner version in an organization.
Returns the runner version
and the dates when registration and runtime support will end.

Authenticated users must have admin access to the organization to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/actions/runners/deprecations/{version}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsRunnerVersionDeprecationForOrg -Org 'github' -Version '2.328.0'
```

Invokes GET /orgs/{org}/actions/runners/deprecations/{version}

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

### -Version

The runner version to look up.

Path parameter [ version ]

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

OperationId: actions/get-runner-version-deprecation-for-org
Category: actions / self-hosted-runners


## RELATED LINKS

- [](https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-runner-version-end-of-life-schedule-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsRunnerVersionDeprecationForOrg.html)
- [https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-runner-version-end-of-life-schedule-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsRunnerVersionDeprecationForOrg.html]()
{% endraw %}
