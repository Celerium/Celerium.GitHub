---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubPullRequestDismissReview.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Set-GitHubPullRequestDismissReview
---
{% raw %}

# Set-GitHubPullRequestDismissReview

## SYNOPSIS

Dismiss a review for a pull request

## SYNTAX

### Default (Default)

```
Set-GitHubPullRequestDismissReview [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 [-ReviewId] <long> -Message <string> [-BodyEvent <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubPullRequestDismissReview [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 [-ReviewId] <long> -Body <Object> [-Message <string>] [-BodyEvent <string>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetPullRequestDismissReview

## DESCRIPTION

The Set-GitHubPullRequestDismissReview cmdlet invokes the PUT method of the /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/dismissals endpoint (Dismiss a review for a pull request)

Dismisses a specified review on a pull request.
[!NOTE]
To dismiss a pull request review on a protected branch (https://docs.github.com/rest/branches/branch-protection), you must be a repository administrator or be included in the list of people or teams who can dismiss pull request reviews.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github-commitcomment.raw+json': Returns the raw markdown body.
Response will include 'body'.
This is the default if you do not pass any specific media type.
- 'application/vnd.github-commitcomment.text+json': Returns a text only representation of the markdown body.
Response will include 'body_text'.
- 'application/vnd.github-commitcomment.html+json': Returns HTML rendered from the body's markdown.
Response will include 'body_html'.
- 'application/vnd.github-commitcomment.full+json': Returns raw, text, and HTML representations.
Response will include 'body', 'body_text', and 'body_html'.

Endpoint: PUT /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/dismissals
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubPullRequestDismissReview -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -ReviewId 1 -Message 'You are dismissed' -Body @{ key = 'value' }
```

Invokes PUT /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/dismissals

### EXAMPLE 2

```powershell
Set-GitHubPullRequestDismissReview -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -ReviewId 1 -Body @{ message = 'You are dismissed' }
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

### -BodyEvent

The event value of the request

Body property [ event ]

Allowed values:
'DISMISS'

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

### -Message

The message for the pull request review dismissal

Required unless -Body is used

```yaml
Type: System.String
DefaultValue: ''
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

### -PullNumber

The number that identifies the pull request.

Path parameter [ pull_number ]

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

### -ReviewId

The unique identifier of the review.

Path parameter [ review_id ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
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

OperationId: pulls/dismiss-review
Category: pulls / reviews


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#dismiss-a-review-for-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubPullRequestDismissReview.html)
- [https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#dismiss-a-review-for-a-pull-request
https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubPullRequestDismissReview.html]()
{% endraw %}
