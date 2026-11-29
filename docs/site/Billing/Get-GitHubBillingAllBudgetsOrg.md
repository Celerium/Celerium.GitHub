---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingAllBudgetsOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Billing
PlatyPS schema version: 2024-05-01
title: Get-GitHubBillingAllBudgetsOrg
---
{% raw %}

# Get-GitHubBillingAllBudgetsOrg

## SYNOPSIS

Get all budgets for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubBillingAllBudgetsOrg [-Org] <string> [-Page <long>] [-PerPage <long>] [-Scope <string>]
 [-User <string>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHBillingAllBudgetsOrg

## DESCRIPTION

The Get-GitHubBillingAllBudgetsOrg cmdlet invokes the GET method of the /organizations/{org}/settings/billing/budgets endpoint (Get all budgets for an organization)

Gets all budgets for an organization.
The authenticated user must be an organization admin or billing manager.
Each page returns up to 100 budgets.

Endpoint: GET /organizations/{org}/settings/billing/budgets
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubBillingAllBudgetsOrg -Org 'github'
```

Invokes GET /organizations/{org}/settings/billing/budgets

### EXAMPLE 2

```powershell
Get-GitHubBillingAllBudgetsOrg -Org 'github' -AllResults
```

Returns the items of every page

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

### -AllResults

Follows the pagination links & returns the items of every page.
100 items are requested per page unless the per page parameter is used

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -Page

The page number of the results to fetch.

Query parameter [ page ]

Default value: 1

```yaml
Type: System.Int64
DefaultValue: 0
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

### -PerPage

The number of results per page (max 100).

Query parameter [ per_page ]

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Scope

Filter budgets by scope type.

- 'organization': Budgets scoped to the organization.
- 'repository': Budgets scoped to a repository.
- 'multi_user_customer': Universal budgets that apply to all users in the organization.
- 'user': Budgets scoped to an individual user.

Query parameter [ scope ]

Allowed values:
'enterprise', 'organization', 'repository', 'cost_center', 'multi_user_customer', 'user'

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

### -User

Filter consumed amount details for budgets by the specified user login.

Query parameter [ user ]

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

OperationId: billing/get-all-budgets-org
Category: billing / budgets


## RELATED LINKS

- [](https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-all-budgets-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingAllBudgetsOrg.html)
- [https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-all-budgets-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingAllBudgetsOrg.html]()
{% endraw %}
