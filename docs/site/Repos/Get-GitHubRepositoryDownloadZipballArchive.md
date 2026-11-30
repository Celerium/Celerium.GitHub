---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryDownloadZipballArchive.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryDownloadZipballArchive
---
{% raw %}

# Get-GitHubRepositoryDownloadZipballArchive

## SYNOPSIS

Download a repository archive (zip)

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryDownloadZipballArchive [-Owner] <string> [-Repo] <string> [-Ref] <string>
 [-OutFile <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryDownloadZipballArchive

## DESCRIPTION

The Get-GitHubRepositoryDownloadZipballArchive cmdlet invokes the GET method of the /repos/{owner}/{repo}/zipball/{ref} endpoint (Download a repository archive (zip))

Gets a redirect URL to download a zip archive for a repository.
If you omit ':ref', the repository's default branch (usually
'main') will be used.
Please make sure your HTTP framework is configured to follow redirects or you will need to use
the 'Location' header to make a second 'GET' request.
[!NOTE]
For private repositories, these links are temporary and expire after five minutes.
If the repository is empty, you will receive a 404 when you follow the redirect.

Endpoint: GET /repos/{owner}/{repo}/zipball/{ref}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/zipball/{ref}

### EXAMPLE 2

```powershell
' -OutFile '.\download.bin'
```

Saves the downloaded content to a file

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

### -OutFile

The path of the file the downloaded content is saved to.
A file info object is returned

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

The ref value of the request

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

OperationId: repos/download-zipball-archive
Category: repos / contents


## RELATED LINKS

- [](https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-zip
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryDownloadZipballArchive.html)
- [https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-zip
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryDownloadZipballArchive.html]()
{% endraw %}
