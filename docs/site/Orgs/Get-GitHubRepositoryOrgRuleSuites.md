---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleSuites.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryOrgRuleSuites
---
{% raw %}

# Get-GitHubRepositoryOrgRuleSuites

## SYNOPSIS

List organization rule suites

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryOrgRuleSuites [-Org] <string> [-Ref <string>] [-RepositoryName <string>]
 [-TimePeriod <string>] [-ActorName <string>] [-RuleSuiteResult <string>] [-EvaluateStatus <string>]
 [-PerPage <long>] [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryOrgRuleSuites

## DESCRIPTION

The Get-GitHubRepositoryOrgRuleSuites cmdlet invokes the GET method of the /orgs/{org}/rulesets/rule-suites endpoint (List organization rule suites)

Lists suites of rule evaluations at the organization level.
For more information, see "Managing rulesets for repositories in your organization (https://docs.github.com/organizations/managing-organization-settings/managing-rulesets-for-repositories-in-your-organization#viewing-insights-for-rulesets)."

Endpoint: GET /orgs/{org}/rulesets/rule-suites
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryOrgRuleSuites -Org 'github'
```

Invokes GET /orgs/{org}/rulesets/rule-suites

### EXAMPLE 2

```powershell
Get-GitHubRepositoryOrgRuleSuites -Org 'github' -AllResults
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

### -ActorName

The handle for the GitHub user account to filter on.
When specified, only rule evaluations triggered by this actor will be returned.

Query parameter [ actor_name ]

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

### -EvaluateStatus

The evaluate status to filter on.
When specified, only rule suites resulting from rulesets with the specified evaluate status will be returned.
- 'all' - all rule suites will be returned.
- 'active' - only rule suites resulting from rulesets in active (non-evaluate) mode will be returned.
- 'evaluate' - only rule suites resulting from rulesets in evaluate mode will be returned.

Query parameter [ evaluate_status ]

Default value: all

Allowed values:
'all', 'active', 'evaluate'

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

### -Page

The page number of the results to fetch.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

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
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ per_page ]

Default value: 30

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

### -Ref

The name of the ref.
Cannot contain wildcard characters.
Optionally prefix with 'refs/heads/' to limit to branches or 'refs/tags/' to limit to tags.
Omit the prefix to search across all refs.
When specified, only rule evaluations triggered for this ref will be returned.

Query parameter [ ref ]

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

### -RepositoryName

The name of the repository to filter on.

Query parameter [ repository_name ]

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

### -RuleSuiteResult

The rule suite results to filter on.
When specified, only suites with this result will be returned.

Query parameter [ rule_suite_result ]

Default value: all

Allowed values:
'pass', 'fail', 'bypass', 'all'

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

### -TimePeriod

The time period to filter by.

For example, 'day' will filter for rule suites that occurred in the past 24 hours, and 'week' will filter for rule suites that occurred in the past 7 days (168 hours).

Query parameter [ time_period ]

Default value: day

Allowed values:
'hour', 'day', 'week', 'month'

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

OperationId: repos/get-org-rule-suites
Category: orgs / rule-suites


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#list-organization-rule-suites
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleSuites.html)
- [https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#list-organization-rule-suites
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleSuites.html]()
{% endraw %}
