---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationCodeReviewRunner.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotOrganizationCodeReviewRunner
---
{% raw %}

# Get-GitHubCopilotOrganizationCodeReviewRunner

## SYNOPSIS

Get the Copilot code review runner configuration for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotOrganizationCodeReviewRunner [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotOrganizationCodeReviewRunner

## DESCRIPTION

The Get-GitHubCopilotOrganizationCodeReviewRunner cmdlet invokes the GET method of the /orgs/{org}/copilot/code-review/runner endpoint (Get the Copilot code review runner configuration for an organization)

Gets the runner configuration that Copilot code review uses for an organization.
Until the organization saves a Copilot code review runner configuration, the response reports the values
inherited from the organization's Copilot coding agent runner configuration, with 'configured_by' set to 'coding_agent'.

Organization owners can use this endpoint.
OAuth app tokens and personal access tokens (classic) need either the
'manage_billing:copilot' or 'read:org' scope.
GitHub App tokens and fine-grained personal access tokens are not supported.

Endpoint: GET /orgs/{org}/copilot/code-review/runner
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotOrganizationCodeReviewRunner -Org 'github'
```

Invokes GET /orgs/{org}/copilot/code-review/runner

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

OperationId: copilot/get-organization-code-review-runner
Category: copilot / copilot-code-review
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-runner-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationCodeReviewRunner.html)
- [https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-runner-configuration-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationCodeReviewRunner.html]()
{% endraw %}
