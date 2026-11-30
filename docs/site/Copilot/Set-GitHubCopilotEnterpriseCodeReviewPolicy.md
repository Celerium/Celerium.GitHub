---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotEnterpriseCodeReviewPolicy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Set-GitHubCopilotEnterpriseCodeReviewPolicy
---
{% raw %}

# Set-GitHubCopilotEnterpriseCodeReviewPolicy

## SYNOPSIS

Set the Copilot code review policy for an enterprise

## SYNTAX

### Default (Default)

```
Set-GitHubCopilotEnterpriseCodeReviewPolicy [-Enterprise] <string> -PolicyState <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCopilotEnterpriseCodeReviewPolicy [-Enterprise] <string> -Body <Object>
 [-PolicyState <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCopilotEnterpriseCodeReviewPolicy

## DESCRIPTION

The Set-GitHubCopilotEnterpriseCodeReviewPolicy cmdlet invokes the PUT method of the /enterprises/{enterprise}/copilot/policies/code-review endpoint (Set the Copilot code review policy for an enterprise)

Sets the configured Copilot code review policy for an enterprise, using the same
asynchronous propagation and notifications as enterprise settings.
Policies that
depend on Copilot code review keep their values.

Enterprise owners and users with the 'write_enterprise_ai_controls' permission can use this endpoint.
OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope.
GitHub App tokens and fine-grained personal access tokens are not supported.

Standalone enterprises support enabled and disabled policies, but cannot delegate
policy to organization administrators.
Invalid or unsupported input does not change any policy.

Endpoint: PUT /enterprises/{enterprise}/copilot/policies/code-review
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -PolicyState 'enabled_for_all_organizations' -Body @{ key = 'value' }
```

Invokes PUT /enterprises/{enterprise}/copilot/policies/code-review

### EXAMPLE 2

```powershell
' -Body @{ policy_state = 'enabled_for_all_organizations' }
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

### -PolicyState

The enterprise's Copilot code review policy.

Required unless -Body is used

Body property [ policy_state ]

Allowed values:
'enabled_for_all_organizations', 'disabled_for_all_organizations', 'configured_by_organization_admins'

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

OperationId: copilot/set-enterprise-code-review-policy
Category: copilot / copilot-code-review
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotEnterpriseCodeReviewPolicy.html)
- [https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotEnterpriseCodeReviewPolicy.html]()
{% endraw %}
