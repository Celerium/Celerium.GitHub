---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssue.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: Get-GitHubIssue
---
{% raw %}

# Get-GitHubIssue

## SYNOPSIS

Get an issue

## SYNTAX

### __AllParameterSets

```
Get-GitHubIssue [-Owner] <string> [-Repo] <string> [-IssueNumber] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHIssue

## DESCRIPTION

The Get-GitHubIssue cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/{issue_number} endpoint (Get an issue)

The API returns a '301 Moved Permanently' status (https://docs.github.com/rest/guides/best-practices-for-using-the-rest-api#follow-redirects) if the issue was
transferred (https://docs.github.com/articles/transferring-an-issue-to-another-repository/) to another repository.
If
the issue was transferred to or deleted from a repository where the authenticated user lacks read access, the API
returns a '404 Not Found' status.
If the issue was deleted from a repository where the authenticated user has read
access, the API returns a '410 Gone' status.
To receive webhook events for transferred and deleted issues, subscribe
to the 'issues' (https://docs.github.com/webhooks/event-payloads/#issues) webhook.
[!NOTE]
GitHub's REST API considers every pull request an issue, but not every issue is a pull request.
For this reason, "Issues" endpoints may return both issues and pull requests in the response.
You can identify pull requests by the 'pull_request' key.
Be aware that the 'id' of a pull request returned from "Issues" endpoints will be an _issue id_.
To find out the pull request id, use the "List pull requests (https://docs.github.com/rest/pulls/pulls#list-pull-requests)" endpoint.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github.raw+json': Returns the raw markdown body.
Response will include 'body'.
This is the default if you do not pass any specific media type.
- 'application/vnd.github.text+json': Returns a text only representation of the markdown body.
Response will include 'body_text'.
- 'application/vnd.github.html+json': Returns HTML rendered from the body's markdown.
Response will include 'body_html'.
- 'application/vnd.github.full+json': Returns raw, text, and HTML representations.
Response will include 'body', 'body_text', and 'body_html'.

Endpoint: GET /repos/{owner}/{repo}/issues/{issue_number}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1
```

Invokes GET /repos/{owner}/{repo}/issues/{issue_number}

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

OperationId: issues/get
Category: issues / issues


## RELATED LINKS

- [](https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#get-an-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssue.html)
- [https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#get-an-issue
https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssue.html]()
{% endraw %}
