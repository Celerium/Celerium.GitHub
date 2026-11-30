---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitRef.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Git
PlatyPS schema version: 2024-05-01
title: Get-GitHubGitRef
---
{% raw %}

# Get-GitHubGitRef

## SYNOPSIS

Get a reference

## SYNTAX

### __AllParameterSets

```
Get-GitHubGitRef [-Owner] <string> [-Repo] <string> [-Ref] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHGitRef

## DESCRIPTION

The Get-GitHubGitRef cmdlet invokes the GET method of the /repos/{owner}/{repo}/git/ref/{ref} endpoint (Get a reference)

Returns a single reference from your Git database.
The ':ref' in the URL must be formatted as 'heads/<branch name>' for branches and 'tags/<tag name>' for tags.
If the ':ref' doesn't match an existing ref, a '404' is returned.
[!NOTE]
You need to explicitly request a pull request (https://docs.github.com/rest/pulls/pulls#get-a-pull-request) to trigger a test merge commit, which checks the mergeability of pull requests.
For more information, see "Checking mergeability of pull requests (https://docs.github.com/rest/guides/getting-started-with-the-git-database-api#checking-mergeability-of-pull-requests)".

Endpoint: GET /repos/{owner}/{repo}/git/ref/{ref}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubGitRef -Owner 'octocat' -Repo 'Hello-World' -Ref 'heads/feature-a'
```

Invokes GET /repos/{owner}/{repo}/git/ref/{ref}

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

### -Ref

The Git reference.
For more information, see "Git References (https://git-scm.com/book/en/v2/Git-Internals-Git-References)" in the Git documentation.

Path parameter [ ref ]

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

OperationId: git/get-ref
Category: git / refs


## RELATED LINKS

- [](https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#get-a-reference
https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitRef.html)
- [https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#get-a-reference
https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitRef.html]()
{% endraw %}
