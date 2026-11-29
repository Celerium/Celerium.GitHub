---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Core/Get-GitHubLastResponse.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Core
PlatyPS schema version: 2024-05-01
title: Get-GitHubLastResponse
---
{% raw %}

# Get-GitHubLastResponse

## SYNOPSIS

Gets the metadata of the last GitHub API response

## SYNTAX

### __AllParameterSets

```
Get-GitHubLastResponse
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHLastResponse

## DESCRIPTION

The Get-GitHubLastResponse function returns the details of the last HTTP response received by
Invoke-GitHubRequest (including failed requests)

Properties: StatusCode, Method, Uri, RequestId, Timestamp, Headers &
RateLimit (Limit, Remaining, Used, Reset as a UTC DateTime, Resource)

Returns nothing when no request has been made yet

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubLastResponse
```

Returns the last response metadata

### EXAMPLE 2

```powershell
(Get-GitHubLastResponse).RateLimit.Remaining
```

Returns the number of requests left in the current rate limit window

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Aliases: Get-GHLastResponse


## RELATED LINKS

- [](https://celerium.github.io/Celerium.GitHub/site/Core/Get-GitHubLastResponse.html)
{% endraw %}
