---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Set-GitHubActivityStarRepoForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Set-GitHubActivityStarRepoForAuthenticatedUser
---
{% raw %}

# Set-GitHubActivityStarRepoForAuthenticatedUser

## SYNOPSIS

Star a repository for the authenticated user

## SYNTAX

### __AllParameterSets

```
Set-GitHubActivityStarRepoForAuthenticatedUser [-Owner] <string> [-Repo] <string> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActivityStarRepoForAuthenticatedUser

## DESCRIPTION

The Set-GitHubActivityStarRepoForAuthenticatedUser cmdlet invokes the PUT method of the /user/starred/{owner}/{repo} endpoint (Star a repository for the authenticated user)

Note that you'll need to set 'Content-Length' to zero when calling out to this endpoint.
For more information, see "HTTP method (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#http-method)."

Endpoint: PUT /user/starred/{owner}/{repo}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubActivityStarRepoForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'
```

Invokes PUT /user/starred/{owner}/{repo}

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: activity/star-repo-for-authenticated-user
Category: activity / starring
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#star-a-repository-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Set-GitHubActivityStarRepoForAuthenticatedUser.html)
- [https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#star-a-repository-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Set-GitHubActivityStarRepoForAuthenticatedUser.html]()
{% endraw %}
