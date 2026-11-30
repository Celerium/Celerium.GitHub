---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsOrgActionsPolicy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsOrgActionsPolicy
---
{% raw %}

# Get-GitHubActionsOrgActionsPolicy

## SYNOPSIS

Get an organization Actions policy

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsOrgActionsPolicy [-Org] <string> [-PolicyId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsOrgActionsPolicy

## DESCRIPTION

The Get-GitHubActionsOrgActionsPolicy cmdlet invokes the GET method of the /orgs/{org}/actions/policies/{policy_id} endpoint (Get an organization Actions policy)

Get a specific Actions policy for an organization.

Endpoint: GET /orgs/{org}/actions/policies/{policy_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsOrgActionsPolicy -Org 'github' -PolicyId 1
```

Invokes GET /orgs/{org}/actions/policies/{policy_id}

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

### -PolicyId

The ID of the policy.

Path parameter [ policy_id ]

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

OperationId: actions/get-org-actions-policy
Category: actions / policies


## RELATED LINKS

- [](https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#get-an-organization-actions-policy
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsOrgActionsPolicy.html)
- [https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#get-an-organization-actions-policy
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsOrgActionsPolicy.html]()
{% endraw %}
