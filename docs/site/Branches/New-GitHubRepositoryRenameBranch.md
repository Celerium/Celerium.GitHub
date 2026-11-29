---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Branches/New-GitHubRepositoryRenameBranch.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Branches
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryRenameBranch
---
{% raw %}

# New-GitHubRepositoryRenameBranch

## SYNOPSIS

Rename a branch

## SYNTAX

### Default (Default)

```
New-GitHubRepositoryRenameBranch [-Owner] <string> [-Repo] <string> [-Branch] <string>
 -NewName <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubRepositoryRenameBranch [-Owner] <string> [-Repo] <string> [-Branch] <string>
 -Body <Object> [-NewName <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryRenameBranch

## DESCRIPTION

The New-GitHubRepositoryRenameBranch cmdlet invokes the POST method of the /repos/{owner}/{repo}/branches/{branch}/rename endpoint (Rename a branch)

Renames a branch in a repository.
[!NOTE]
Although the API responds immediately, the branch rename process might take some extra time to complete in the background.
You won't be able to push to the old branch name while the rename process is in progress.
For more information, see "Renaming a branch (https://docs.github.com/github/administering-a-repository/renaming-a-branch)".

The authenticated user must have push access to the branch.
If the branch is the default branch, the authenticated user must also have admin or owner permissions.

In order to rename the default branch, fine-grained access tokens also need the 'administration:write' repository permission.

Endpoint: POST /repos/{owner}/{repo}/branches/{branch}/rename
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -NewName 'my_renamed_branch' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/branches/{branch}/rename

### EXAMPLE 2

```powershell
' -Body @{ new_name = 'my_renamed_branch' }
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

### -NewName

The new name of the branch.

Required unless -Body is used

Body property [ new_name ]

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

OperationId: repos/rename-branch
Category: branches / branches


## RELATED LINKS

- [](https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#rename-a-branch
https://celerium.github.io/Celerium.GitHub/site/Branches/New-GitHubRepositoryRenameBranch.html)
- [https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#rename-a-branch
https://celerium.github.io/Celerium.GitHub/site/Branches/New-GitHubRepositoryRenameBranch.html]()
{% endraw %}
