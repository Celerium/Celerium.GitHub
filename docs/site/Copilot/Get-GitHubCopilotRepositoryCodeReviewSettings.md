---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotRepositoryCodeReviewSettings.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotRepositoryCodeReviewSettings
---
{% raw %}

# Get-GitHubCopilotRepositoryCodeReviewSettings

## SYNOPSIS

Get Copilot code review settings for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotRepositoryCodeReviewSettings [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotRepositoryCodeReviewSettings

## DESCRIPTION

The Get-GitHubCopilotRepositoryCodeReviewSettings cmdlet invokes the GET method of the /repos/{owner}/{repo}/copilot/code-review/settings endpoint (Get Copilot code review settings for a repository)

Gets the Copilot code review settings for a repository.
These settings tune how Copilot code review
reviews pull requests in the repository.
They do not enable Copilot code review.

'review_effort.configured' is 'null' when the repository inherits its review effort from the organization,
the enterprise, or GitHub's default.
'review_effort.effective' is the review effort that reviews use when the
requester and the pull request do not choose one.
Only review efforts available for the repository are reported;
when reviews would use an unavailable effort, 'review_effort.effective' is the review effort they would use without it.

Repository administrators can use this endpoint.
OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/copilot/code-review/settings
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotRepositoryCodeReviewSettings -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/copilot/code-review/settings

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

OperationId: copilot/get-repository-code-review-settings
Category: copilot / copilot-code-review


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-copilot-code-review-settings-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotRepositoryCodeReviewSettings.html)
- [https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-copilot-code-review-settings-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotRepositoryCodeReviewSettings.html]()
{% endraw %}
