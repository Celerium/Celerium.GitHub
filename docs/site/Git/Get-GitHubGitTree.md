---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitTree.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Git
PlatyPS schema version: 2024-05-01
title: Get-GitHubGitTree
---
{% raw %}

# Get-GitHubGitTree

## SYNOPSIS

Get a tree

## SYNTAX

### __AllParameterSets

```
Get-GitHubGitTree [-Owner] <string> [-Repo] <string> [-TreeSha] <string> [-Recursive <string>]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHGitTree

## DESCRIPTION

The Get-GitHubGitTree cmdlet invokes the GET method of the /repos/{owner}/{repo}/git/trees/{tree_sha} endpoint (Get a tree)

Returns a single tree using the SHA1 value or ref name for that tree.

If 'truncated' is 'true' in the response then the number of items in the 'tree' array exceeded our maximum limit.
If you need to fetch more items, use the non-recursive method of fetching trees, and fetch one sub-tree at a time.
[!NOTE]
The limit for the 'tree' array is 100,000 entries with a maximum size of 7 MB when using the 'recursive' parameter.

Endpoint: GET /repos/{owner}/{repo}/git/trees/{tree_sha}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/git/trees/{tree_sha}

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

### -Recursive

Setting this parameter to any value returns the objects or subtrees referenced by the tree specified in ':tree_sha'.
For example, setting 'recursive' to any of the following will enable returning objects or subtrees: '0', '1', '"true"', and '"false"'.
Omit this parameter to prevent recursively returning objects or subtrees.

Query parameter [ recursive ]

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

### -TreeSha

The SHA1 value or ref (branch or tag) name of the tree.

Path parameter [ tree_sha ]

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

OperationId: git/get-tree
Category: git / trees


## RELATED LINKS

- [](https://docs.github.com/rest/git/trees?apiVersion=2026-03-10#get-a-tree
https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitTree.html)
- [https://docs.github.com/rest/git/trees?apiVersion=2026-03-10#get-a-tree
https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitTree.html]()
{% endraw %}
