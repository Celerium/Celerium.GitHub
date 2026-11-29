---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotEnterpriseCodeReviewPolicy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotEnterpriseCodeReviewPolicy
---
{% raw %}

# Get-GitHubCopilotEnterpriseCodeReviewPolicy

## SYNOPSIS

Get the Copilot code review policy for an enterprise

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotEnterpriseCodeReviewPolicy [-Enterprise] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotEnterpriseCodeReviewPolicy

## DESCRIPTION

The Get-GitHubCopilotEnterpriseCodeReviewPolicy cmdlet invokes the GET method of the /enterprises/{enterprise}/copilot/policies/code-review endpoint (Get the Copilot code review policy for an enterprise)

Gets the configured Copilot code review policy for an enterprise.
This does not return a user's effective access, preview approval controls, or automatic-review rulesets.

Enterprise owners and users with the 'read_enterprise_ai_controls' permission can use this endpoint.
OAuth app tokens and personal access tokens (classic) need the 'read:enterprise' scope.
GitHub App tokens and fine-grained personal access tokens are not supported.

Endpoint: GET /enterprises/{enterprise}/copilot/policies/code-review
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /enterprises/{enterprise}/copilot/policies/code-review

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

### -Enterprise

The slug version of the enterprise name.

Path parameter [ enterprise ]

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

OperationId: copilot/get-enterprise-code-review-policy
Category: copilot / copilot-code-review
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotEnterpriseCodeReviewPolicy.html)
- [https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotEnterpriseCodeReviewPolicy.html]()
{% endraw %}
