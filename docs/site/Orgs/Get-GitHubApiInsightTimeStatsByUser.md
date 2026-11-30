---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubApiInsightTimeStatsByUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubApiInsightTimeStatsByUser
---
{% raw %}

# Get-GitHubApiInsightTimeStatsByUser

## SYNOPSIS

Get time stats by user

## SYNTAX

### __AllParameterSets

```
Get-GitHubApiInsightTimeStatsByUser [-Org] <string> [-UserId] <string> -MinTimestamp <string>
 -TimestampIncrement <string> [-MaxTimestamp <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHApiInsightTimeStatsByUser

## DESCRIPTION

The Get-GitHubApiInsightTimeStatsByUser cmdlet invokes the GET method of the /orgs/{org}/insights/api/time-stats/users/{user_id} endpoint (Get time stats by user)

Get the number of API requests and rate-limited requests made within an organization by a specific user over a specified time period.

Under normal conditions, you can expect API data to appear within 4-6 hours after making a request.
During incidents or periods of unusually high volume, it may take longer to show up.

Endpoint: GET /orgs/{org}/insights/api/time-stats/users/{user_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -MinTimestamp '<min_timestamp>' -TimestampIncrement '<timestamp_increment>'
```

Invokes GET /orgs/{org}/insights/api/time-stats/users/{user_id}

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

### -MaxTimestamp

The maximum timestamp to query for stats.
Defaults to the time 30 days ago.
This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

Query parameter [ max_timestamp ]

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

### -MinTimestamp

The minimum timestamp to query for stats.
This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

Query parameter [ min_timestamp ]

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

### -TimestampIncrement

The increment of time used to breakdown the query results (5m, 10m, 1h, etc.)

Query parameter [ timestamp_increment ]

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

### -UserId

The ID of the user to query for stats

Path parameter [ user_id ]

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

OperationId: api-insights/get-time-stats-by-user
Category: orgs / api-insights


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubApiInsightTimeStatsByUser.html)
- [https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-user
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubApiInsightTimeStatsByUser.html]()
{% endraw %}
