---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCommunityProfileMetrics.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Metrics
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryCommunityProfileMetrics
---
{% raw %}

# Get-GitHubRepositoryCommunityProfileMetrics

## SYNOPSIS

Get community profile metrics

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryCommunityProfileMetrics [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryCommunityProfileMetrics

## DESCRIPTION

The Get-GitHubRepositoryCommunityProfileMetrics cmdlet invokes the GET method of the /repos/{owner}/{repo}/community/profile endpoint (Get community profile metrics)

Returns all community profile metrics for a repository.
The repository cannot be a fork.

The returned metrics include an overall health score, the repository description, the presence of documentation, the
detected code of conduct, the detected license, and the presence of ISSUE\_TEMPLATE, PULL\_REQUEST\_TEMPLATE,
README, and CONTRIBUTING files.

The 'health_percentage' score is defined as a percentage of how many of
the recommended community health files are present.
For more information, see
"About community profiles for public repositories (https://docs.github.com/communities/setting-up-your-project-for-healthy-contributions/about-community-profiles-for-public-repositories)."

'content_reports_enabled' is only returned for organization-owned repositories.

Endpoint: GET /repos/{owner}/{repo}/community/profile
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryCommunityProfileMetrics -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/community/profile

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

OperationId: repos/get-community-profile-metrics
Category: metrics / community


## RELATED LINKS

- [](https://docs.github.com/rest/metrics/community?apiVersion=2026-03-10#get-community-profile-metrics
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCommunityProfileMetrics.html)
- [https://docs.github.com/rest/metrics/community?apiVersion=2026-03-10#get-community-profile-metrics
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCommunityProfileMetrics.html]()
{% endraw %}
