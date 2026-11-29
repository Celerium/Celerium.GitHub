---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityUnstarRepoForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Remove-GitHubActivityUnstarRepoForAuthenticatedUser
---
{% raw %}

# Remove-GitHubActivityUnstarRepoForAuthenticatedUser

## SYNOPSIS

Unstar a repository for the authenticated user

## SYNTAX

### __AllParameterSets

```
Remove-GitHubActivityUnstarRepoForAuthenticatedUser [-Owner] <string> [-Repo] <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveActivityUnstarRepoForAuthenticatedUser

## DESCRIPTION

The Remove-GitHubActivityUnstarRepoForAuthenticatedUser cmdlet invokes the DELETE method of the /user/starred/{owner}/{repo} endpoint (Unstar a repository for the authenticated user)

Unstar a repository that the authenticated user has previously starred.

Endpoint: DELETE /user/starred/{owner}/{repo}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubActivityUnstarRepoForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'
```

Invokes DELETE /user/starred/{owner}/{repo}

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

OperationId: activity/unstar-repo-for-authenticated-user
Category: activity / starring
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#unstar-a-repository-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityUnstarRepoForAuthenticatedUser.html)
- [https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#unstar-a-repository-for-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityUnstarRepoForAuthenticatedUser.html]()
{% endraw %}
