---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotUsersOneDayUsageMetrics.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotUsersOneDayUsageMetrics
---
{% raw %}

# Get-GitHubCopilotUsersOneDayUsageMetrics

## SYNOPSIS

Get Copilot users usage metrics for a specific day

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotUsersOneDayUsageMetrics [-Enterprise] <string> -Day <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotUsersOneDayUsageMetrics

## DESCRIPTION

The Get-GitHubCopilotUsersOneDayUsageMetrics cmdlet invokes the GET method of the /enterprises/{enterprise}/copilot/metrics/reports/users-1-day endpoint (Get Copilot users usage metrics for a specific day)

Use this endpoint to retrieve download links for the Copilot user usage metrics report for a specific day.
The report provides detailed user-level usage data and engagement metrics for Copilot features across the enterprise.

The report contains user-specific metrics for the specified day, including individual user engagement statistics, feature usage patterns, and adoption metrics broken down by user.
This report allows authorized users to analyze Copilot usage at the user level to understand adoption patterns and identify opportunities for increased engagement.

Reports are generated daily and made available for download through signed URLs with a limited expiration time.
The response includes download links to the report files, along with the specific date of the report.
The report covers a complete day for which data has been processed.
Reports are available starting from October 10, 2025, and historical data can be accessed for up to 1 year from the current date.

Enterprise owners, billing managers, and authorized users with fine-grained "View Enterprise Copilot Metrics" permission can retrieve Copilot metrics reports for the enterprise.
OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'read:enterprise' scopes to use this endpoint.

Endpoint: GET /enterprises/{enterprise}/copilot/metrics/reports/users-1-day
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Day '2025-10-13'
```

Invokes GET /enterprises/{enterprise}/copilot/metrics/reports/users-1-day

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

### -Day

The day to request data for, in 'YYYY-MM-DD' format.

Query parameter [ day ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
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

OperationId: copilot/copilot-users-one-day-usage-metrics
Category: copilot / copilot-usage-metrics


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-users-usage-metrics-for-a-specific-day
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotUsersOneDayUsageMetrics.html)
- [https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-users-usage-metrics-for-a-specific-day
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotUsersOneDayUsageMetrics.html]()
{% endraw %}
