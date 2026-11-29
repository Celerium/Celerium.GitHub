---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Checks/Get-GitHubCheckForSuite.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Checks
PlatyPS schema version: 2024-05-01
title: Get-GitHubCheckForSuite
---
{% raw %}

# Get-GitHubCheckForSuite

## SYNOPSIS

List check runs in a check suite

## SYNTAX

### __AllParameterSets

```
Get-GitHubCheckForSuite [-Owner] <string> [-Repo] <string> [-CheckSuiteId] <long>
 [-CheckName <string>] [-Status <string>] [-Filter <string>] [-PerPage <long>] [-Page <long>]
 [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCheckForSuite

## DESCRIPTION

The Get-GitHubCheckForSuite cmdlet invokes the GET method of the /repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs endpoint (List check runs in a check suite)

Lists check runs for a check suite using its 'id'.
[!NOTE]
The endpoints to manage checks only look for pushes in the repository where the check suite or check run were created.
Pushes to a branch in a forked repository are not detected and return an empty 'pull_requests' array.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint on a private repository.

Endpoint: GET /repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCheckForSuite -Owner 'octocat' -Repo 'Hello-World' -CheckSuiteId 1
```

Invokes GET /repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs

### EXAMPLE 2

```powershell
Get-GitHubCheckForSuite -Owner 'octocat' -Repo 'Hello-World' -CheckSuiteId 1 -AllResults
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

### -CheckName

Returns check runs with the specified 'name'.

Query parameter [ check_name ]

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

### -CheckSuiteId

The unique identifier of the check suite.

Path parameter [ check_suite_id ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Filter

Filters check runs by their 'completed_at' timestamp.
'latest' returns the most recent check runs.

Query parameter [ filter ]

Default value: latest

Allowed values:
'latest', 'all'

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

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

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

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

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

### -Status

Returns check runs with the specified 'status'.

Query parameter [ status ]

Allowed values:
'queued', 'in_progress', 'completed'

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: checks/list-for-suite
Category: checks / runs


## RELATED LINKS

- [](https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-runs-in-a-check-suite
https://celerium.github.io/Celerium.GitHub/site/Checks/Get-GitHubCheckForSuite.html)
- [https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-runs-in-a-check-suite
https://celerium.github.io/Celerium.GitHub/site/Checks/Get-GitHubCheckForSuite.html]()
{% endraw %}
