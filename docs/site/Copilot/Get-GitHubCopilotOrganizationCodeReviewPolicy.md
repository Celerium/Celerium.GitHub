---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationCodeReviewPolicy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotOrganizationCodeReviewPolicy
---
{% raw %}

# Get-GitHubCopilotOrganizationCodeReviewPolicy

## SYNOPSIS

Get the Copilot code review policy for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotOrganizationCodeReviewPolicy [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotOrganizationCodeReviewPolicy

## DESCRIPTION

The Get-GitHubCopilotOrganizationCodeReviewPolicy cmdlet invokes the GET method of the /orgs/{org}/copilot/policies/code-review endpoint (Get the Copilot code review policy for an organization)

Gets the configured and effective Copilot code review policy for an organization,
whether organization administrators can edit it, and whether the enterprise or the organization manages it.
This does not return review effort, repository settings, preview approval controls, or automatic-review rulesets.

Organization owners can use this endpoint.
OAuth app tokens and personal access tokens (classic) need either the
'manage_billing:copilot' or 'read:org' scope.
GitHub App tokens and fine-grained personal access tokens are not supported.

Endpoint: GET /orgs/{org}/copilot/policies/code-review
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotOrganizationCodeReviewPolicy -Org 'github'
```

Invokes GET /orgs/{org}/copilot/policies/code-review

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

OperationId: copilot/get-organization-code-review-policy
Category: copilot / copilot-code-review
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationCodeReviewPolicy.html)
- [https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationCodeReviewPolicy.html]()
{% endraw %}
