---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicenseForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Licenses
PlatyPS schema version: 2024-05-01
title: Get-GitHubLicenseForRepo
---
{% raw %}

# Get-GitHubLicenseForRepo

## SYNOPSIS

Get the license for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubLicenseForRepo [-Owner] <string> [-Repo] <string> [-Ref <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHLicenseForRepo

## DESCRIPTION

The Get-GitHubLicenseForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/license endpoint (Get the license for a repository)

This method returns the contents of the repository's license file, if one is detected.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github.raw+json': Returns the raw contents of the license.
- 'application/vnd.github.html+json': Returns the license contents in HTML.
Markup languages are rendered to HTML using GitHub's open-source Markup library (https://github.com/github/markup).

Endpoint: GET /repos/{owner}/{repo}/license
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubLicenseForRepo -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/license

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

The Git reference for the results you want to list.
The 'ref' for a branch can be formatted either as 'refs/heads/<branch name>' or simply '<branch name>'.
To reference a pull request use 'refs/pull/<number>/merge'.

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

OperationId: licenses/get-for-repo
Category: licenses / licenses


## RELATED LINKS

- [](https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-the-license-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicenseForRepo.html)
- [https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-the-license-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicenseForRepo.html]()
{% endraw %}
