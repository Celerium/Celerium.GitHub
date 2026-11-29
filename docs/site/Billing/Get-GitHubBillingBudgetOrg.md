---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingBudgetOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Billing
PlatyPS schema version: 2024-05-01
title: Get-GitHubBillingBudgetOrg
---
{% raw %}

# Get-GitHubBillingBudgetOrg

## SYNOPSIS

Get a budget by ID for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubBillingBudgetOrg [-Org] <string> [-BudgetId] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHBillingBudgetOrg

## DESCRIPTION

The Get-GitHubBillingBudgetOrg cmdlet invokes the GET method of the /organizations/{org}/settings/billing/budgets/{budget_id} endpoint (Get a budget by ID for an organization)

Gets a budget by ID.
The authenticated user must be an organization admin or billing manager.

Endpoint: GET /organizations/{org}/settings/billing/budgets/{budget_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /organizations/{org}/settings/billing/budgets/{budget_id}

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

### -BudgetId

The ID corresponding to the budget.

Path parameter [ budget_id ]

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

OperationId: billing/get-budget-org
Category: billing / budgets


## RELATED LINKS

- [](https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-a-budget-by-id-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingBudgetOrg.html)
- [https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-a-budget-by-id-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingBudgetOrg.html]()
{% endraw %}
