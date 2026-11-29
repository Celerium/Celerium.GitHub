---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryReadmeInDirectory.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryReadmeInDirectory
---
{% raw %}

# Get-GitHubRepositoryReadmeInDirectory

## SYNOPSIS

Get a repository README for a directory

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryReadmeInDirectory [-Owner] <string> [-Repo] <string> [-Dir] <string>
 [-Ref <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryReadmeInDirectory

## DESCRIPTION

The Get-GitHubRepositoryReadmeInDirectory cmdlet invokes the GET method of the /repos/{owner}/{repo}/readme/{dir} endpoint (Get a repository README for a directory)

Gets the README from a repository directory.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github.raw+json': Returns the raw file contents.
This is the default if you do not specify a media type.
- 'application/vnd.github.html+json': Returns the README in HTML.
Markup languages are rendered to HTML using GitHub's open-source Markup library (https://github.com/github/markup).

Endpoint: GET /repos/{owner}/{repo}/readme/{dir}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/readme/{dir}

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

### -Dir

The alternate path to look for a README file

Path parameter [ dir ]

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

### -Ref

The name of the commit/branch/tag.
Default: the repository's default branch.

Query parameter [ ref ]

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

OperationId: repos/get-readme-in-directory
Category: repos / contents


## RELATED LINKS

- [](https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-a-repository-readme-for-a-directory
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryReadmeInDirectory.html)
- [https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-a-repository-readme-for-a-directory
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryReadmeInDirectory.html]()
{% endraw %}
