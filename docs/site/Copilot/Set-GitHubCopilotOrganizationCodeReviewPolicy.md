---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotOrganizationCodeReviewPolicy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Set-GitHubCopilotOrganizationCodeReviewPolicy
---
{% raw %}

# Set-GitHubCopilotOrganizationCodeReviewPolicy

## SYNOPSIS

Set the Copilot code review policy for an organization

## SYNTAX

### Default (Default)

```
Set-GitHubCopilotOrganizationCodeReviewPolicy [-Org] <string> -State <string> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCopilotOrganizationCodeReviewPolicy [-Org] <string> -Body <Object> [-State <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCopilotOrganizationCodeReviewPolicy

## DESCRIPTION

The Set-GitHubCopilotOrganizationCodeReviewPolicy cmdlet invokes the PUT method of the /orgs/{org}/copilot/policies/code-review endpoint (Set the Copilot code review policy for an organization)

Sets the Copilot code review policy for an organization, using the same
user settings propagation and notifications as organization settings.
Policies that
depend on Copilot code review keep their values.

Organization owners can use this endpoint.
OAuth app tokens and personal access tokens (classic) need either the
'manage_billing:copilot' or 'admin:org' scope.
GitHub App tokens and fine-grained personal access tokens are not supported.

When the enterprise manages the policy, the request fails with '409' and the code
'POLICY_MANAGED_BY_ENTERPRISE', even if the requested state matches the effective state.
Invalid input and conflicts do not change any policy.

Endpoint: PUT /orgs/{org}/copilot/policies/code-review
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCopilotOrganizationCodeReviewPolicy -Org 'github' -State 'enabled' -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/copilot/policies/code-review

### EXAMPLE 2

```powershell
Set-GitHubCopilotOrganizationCodeReviewPolicy -Org 'github' -Body @{ state = 'enabled' }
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

### -State

The organization's Copilot code review policy.

Required unless -Body is used

Allowed values:
'enabled', 'disabled'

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

OperationId: copilot/set-organization-code-review-policy
Category: copilot / copilot-code-review
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotOrganizationCodeReviewPolicy.html)
- [https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotOrganizationCodeReviewPolicy.html]()
{% endraw %}
