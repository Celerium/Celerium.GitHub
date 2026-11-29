---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubPullRequestBranch.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pulls
PlatyPS schema version: 2024-05-01
title: Set-GitHubPullRequestBranch
---
{% raw %}

# Set-GitHubPullRequestBranch

## SYNOPSIS

Update a pull request branch

## SYNTAX

### __AllParameterSets

```
Set-GitHubPullRequestBranch [-Owner] <string> [-Repo] <string> [-PullNumber] <long>
 [-ExpectedHeadSha <string>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetPullRequestBranch

## DESCRIPTION

The Set-GitHubPullRequestBranch cmdlet invokes the PUT method of the /repos/{owner}/{repo}/pulls/{pull_number}/update-branch endpoint (Update a pull request branch)

Updates the pull request branch with the latest upstream changes by merging HEAD from the base branch into the pull request branch.
Note: If making a request on behalf of a GitHub App you must also have permissions to write the contents of the head repository.

Endpoint: PUT /repos/{owner}/{repo}/pulls/{pull_number}/update-branch
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubPullRequestBranch -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1
```

Invokes PUT /repos/{owner}/{repo}/pulls/{pull_number}/update-branch

### EXAMPLE 2

```powershell
Set-GitHubPullRequestBranch -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -Body @{ expected_head_sha = '6dcb09b5b57875f334f61aebed695e2e4193db5e' }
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

### -ExpectedHeadSha

The expected SHA of the pull request's HEAD ref.
This is the most recent commit on the pull request's branch.
If the expected SHA does not match the pull request's HEAD, you will receive a '422 Unprocessable Entity' status.
You can use the "List commits (https://docs.github.com/rest/commits/commits#list-commits)" endpoint to find the most recent commit SHA.
Default: SHA of the pull request's current HEAD ref.

Body property [ expected_head_sha ]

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

OperationId: pulls/update-branch
Category: pulls / pulls
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#update-a-pull-request-branch
https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubPullRequestBranch.html)
- [https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#update-a-pull-request-branch
https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubPullRequestBranch.html]()
{% endraw %}
