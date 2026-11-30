---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceCheckPermissionsForDevcontainer.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodespaceCheckPermissionsForDevcontainer
---
{% raw %}

# Get-GitHubCodespaceCheckPermissionsForDevcontainer

## SYNOPSIS

Check if permissions defined by a devcontainer have been accepted by the authenticated user

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodespaceCheckPermissionsForDevcontainer [-Owner] <string> [-Repo] <string> -Ref <string>
 -DevcontainerPath <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodespaceCheckPermissionsForDevcontainer

## DESCRIPTION

The Get-GitHubCodespaceCheckPermissionsForDevcontainer cmdlet invokes the GET method of the /repos/{owner}/{repo}/codespaces/permissions_check endpoint (Check if permissions defined by a devcontainer have been accepted by the authenticated user)

Checks whether the permissions defined by a given devcontainer configuration have been accepted by the authenticated user.

OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/codespaces/permissions_check
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodespaceCheckPermissionsForDevcontainer -Owner 'octocat' -Repo 'Hello-World' -Ref 'master' -DevcontainerPath '.devcontainer/example/devcontainer.json'
```

Invokes GET /repos/{owner}/{repo}/codespaces/permissions_check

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

### -DevcontainerPath

Path to the devcontainer.json configuration to use for the permission check.

Query parameter [ devcontainer_path ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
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

### -Ref

The git reference that points to the location of the devcontainer configuration to use for the permission check.
The value of 'ref' will typically be a branch name ('heads/BRANCH_NAME').
For more information, see "Git References (https://git-scm.com/book/en/v2/Git-Internals-Git-References)" in the Git documentation.

Query parameter [ ref ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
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

OperationId: codespaces/check-permissions-for-devcontainer
Category: codespaces / codespaces


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#check-if-permissions-defined-by-a-devcontainer-have-been-accepted-by-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceCheckPermissionsForDevcontainer.html)
- [https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#check-if-permissions-defined-by-a-devcontainer-have-been-accepted-by-the-authenticated-user
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceCheckPermissionsForDevcontainer.html]()
{% endraw %}
