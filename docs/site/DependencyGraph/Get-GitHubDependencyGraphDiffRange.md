---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphDiffRange.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: DependencyGraph
PlatyPS schema version: 2024-05-01
title: Get-GitHubDependencyGraphDiffRange
---
{% raw %}

# Get-GitHubDependencyGraphDiffRange

## SYNOPSIS

Get a diff of the dependencies between commits

## SYNTAX

### __AllParameterSets

```
Get-GitHubDependencyGraphDiffRange [-Owner] <string> [-Repo] <string> [-Basehead] <string>
 [-Name <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHDependencyGraphDiffRange

## DESCRIPTION

The Get-GitHubDependencyGraphDiffRange cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependency-graph/compare/{basehead} endpoint (Get a diff of the dependencies between commits)

Gets the diff of the dependency changes between two commits of a repository, based on the changes to the dependency manifests made in those commits.

Endpoint: GET /repos/{owner}/{repo}/dependency-graph/compare/{basehead}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/dependency-graph/compare/{basehead}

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

### -Basehead

The base and head Git revisions to compare.
The Git revisions will be resolved to commit SHAs.
Named revisions will be resolved to their corresponding HEAD commits, and an appropriate merge base will be determined.
This parameter expects the format '{base}...{head}'.

Path parameter [ basehead ]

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

### -Name

The full path, relative to the repository root, of the dependency manifest file.

Query parameter [ name ]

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

OperationId: dependency-graph/diff-range
Category: dependency-graph / dependency-review


## RELATED LINKS

- [](https://docs.github.com/rest/dependency-graph/dependency-review?apiVersion=2026-03-10#get-a-diff-of-the-dependencies-between-commits
https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphDiffRange.html)
- [https://docs.github.com/rest/dependency-graph/dependency-review?apiVersion=2026-03-10#get-a-diff-of-the-dependencies-between-commits
https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphDiffRange.html]()
{% endraw %}
