---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueAddBlockedByDependency.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: New-GitHubIssueAddBlockedByDependency
---
{% raw %}

# New-GitHubIssueAddBlockedByDependency

## SYNOPSIS

Add a dependency an issue is blocked by

## SYNTAX

### Default (Default)

```
New-GitHubIssueAddBlockedByDependency [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 -IssueId <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubIssueAddBlockedByDependency [-Owner] <string> [-Repo] <string> [-IssueNumber] <long>
 -Body <Object> [-IssueId <long>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewIssueAddBlockedByDependency

## DESCRIPTION

The New-GitHubIssueAddBlockedByDependency cmdlet invokes the POST method of the /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by endpoint (Add a dependency an issue is blocked by)

You can use the REST API to add a 'blocked by' relationship to an issue.

Creating content too quickly using this endpoint may result in secondary rate limiting.
For more information, see Rate limits for the API (https://docs.github.com/rest/using-the-rest-api/rate-limits-for-the-rest-api#about-secondary-rate-limits)
and Best practices for using the REST API (https://docs.github.com/rest/guides/best-practices-for-using-the-rest-api).

This endpoint supports the following custom media types.
For more information, see Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types).

- 'application/vnd.github.raw+json': Returns the raw Markdown body.
Response will include 'body'.
This is the default if you do not pass any specific media type.
- 'application/vnd.github.text+json': Returns a text only representation of the Markdown body.
Response will include 'body_text'.
- 'application/vnd.github.html+json': Returns HTML rendered from the body's Markdown.
Response will include 'body_html'.
- 'application/vnd.github.full+json': Returns raw, text, and HTML representations.
Response will include 'body', 'body_text', and 'body_html'.

Endpoint: POST /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubIssueAddBlockedByDependency -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -IssueId 1 -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by

### EXAMPLE 2

```powershell
New-GitHubIssueAddBlockedByDependency -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ issue_id = 1 }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -IssueId

The id of the issue that blocks the current issue

Required unless -Body is used

Body property [ issue_id ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IssueNumber

The number that identifies the issue.

Path parameter [ issue_number ]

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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

OperationId: issues/add-blocked-by-dependency
Category: issues / issue-dependencies


## RELATED LINKS

- [](https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#add-a-dependency-an-issue-is-blocked-by
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueAddBlockedByDependency.html)
- [https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#add-a-dependency-an-issue-is-blocked-by
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueAddBlockedByDependency.html]()
{% endraw %}
