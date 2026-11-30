---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Branches/Get-GitHubRepositoryAppsWithAccessToProtectedBranch.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Branches
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryAppsWithAccessToProtectedBranch
---
{% raw %}

# Get-GitHubRepositoryAppsWithAccessToProtectedBranch

## SYNOPSIS

Get apps with access to the protected branch

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryAppsWithAccessToProtectedBranch [-Owner] <string> [-Repo] <string>
 [-Branch] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryAppsWithAccessToProtectedBranch

## DESCRIPTION

The Get-GitHubRepositoryAppsWithAccessToProtectedBranch cmdlet invokes the GET method of the /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps endpoint (Get apps with access to the protected branch)

Protected branches are available in public repositories with GitHub Free and GitHub Free for organizations, and in public and private repositories with GitHub Pro, GitHub Team, GitHub Enterprise Cloud, and GitHub Enterprise Server.
For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

Lists the GitHub Apps that have push access to this branch.
Only GitHub Apps that are installed on the repository and that have been granted write access to the repository contents can be added as authorized actors on a protected branch.

Endpoint: GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps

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

### -Branch

The name of the branch.
Cannot contain wildcard characters.
To use wildcard characters in branch names, use the GraphQL API (https://docs.github.com/graphql).

Path parameter [ branch ]

```yaml
Type: System.String
DefaultValue: ''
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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/get-apps-with-access-to-protected-branch
Category: branches / branch-protection


## RELATED LINKS

- [](https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-apps-with-access-to-the-protected-branch
https://celerium.github.io/Celerium.GitHub/site/Branches/Get-GitHubRepositoryAppsWithAccessToProtectedBranch.html)
- [https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-apps-with-access-to-the-protected-branch
https://celerium.github.io/Celerium.GitHub/site/Branches/Get-GitHubRepositoryAppsWithAccessToProtectedBranch.html]()
{% endraw %}
