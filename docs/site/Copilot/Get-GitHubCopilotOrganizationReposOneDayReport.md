---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationReposOneDayReport.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotOrganizationReposOneDayReport
---
{% raw %}

# Get-GitHubCopilotOrganizationReposOneDayReport

## SYNOPSIS

Get Copilot organization repository report for a specific day

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotOrganizationReposOneDayReport [-Org] <string> -Day <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotOrganizationReposOneDayReport

## DESCRIPTION

The Get-GitHubCopilotOrganizationReposOneDayReport cmdlet invokes the GET method of the /orgs/{org}/copilot/metrics/reports/repos-1-day endpoint (Get Copilot organization repository report for a specific day)

Use this endpoint to retrieve download links for the Copilot organization repository report for a specific day.
The report provides per-repository pull request metrics for Copilot across the organization, with one entry per repository.

The report contains repository-level pull request activity for the specified day, including the Copilot Coding Agent (CCA) and Copilot Code Review (CCR) breakdowns.
Only repositories that had activity on the specified day are included.
Reports are generated daily and made available for download through signed URLs with a limited expiration time.

The response includes download links to the report files, along with the specific date of the report.
The report covers a complete day for which data has been processed.

Organization owners and authorized users with fine-grained "View Organization Copilot Metrics" permission can retrieve Copilot metrics reports for the organization.
OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

For more information about organization metrics attribution, see How are metrics attributed across organizations (https://docs.github.com/copilot/concepts/copilot-metrics#how-are-metrics-attributed-across-organizations).

Endpoint: GET /orgs/{org}/copilot/metrics/reports/repos-1-day
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotOrganizationReposOneDayReport -Org 'github' -Day '2025-10-13'
```

Invokes GET /orgs/{org}/copilot/metrics/reports/repos-1-day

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

OperationId: copilot/copilot-organization-repos-one-day-report
Category: copilot / copilot-usage-metrics


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-repository-report-for-a-specific-day
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationReposOneDayReport.html)
- [https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-repository-report-for-a-specific-day
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationReposOneDayReport.html]()
{% endraw %}
