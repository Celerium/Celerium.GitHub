---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitBlob.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Git
PlatyPS schema version: 2024-05-01
title: Get-GitHubGitBlob
---
{% raw %}

# Get-GitHubGitBlob

## SYNOPSIS

Get a blob

## SYNTAX

### __AllParameterSets

```
Get-GitHubGitBlob [-Owner] <string> [-Repo] <string> [-FileSha] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHGitBlob

## DESCRIPTION

The Get-GitHubGitBlob cmdlet invokes the GET method of the /repos/{owner}/{repo}/git/blobs/{file_sha} endpoint (Get a blob)

The 'content' in the response will always be Base64 encoded.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github.raw+json': Returns the raw blob data.
- 'application/vnd.github+json': Returns a JSON representation of the blob with 'content' as a base64 encoded string.
This is the default if no media type is specified.

Note This endpoint supports blobs up to 100 megabytes in size.

Endpoint: GET /repos/{owner}/{repo}/git/blobs/{file_sha}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/git/blobs/{file_sha}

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

### -FileSha

The file_sha value of the request

Path parameter [ file_sha ]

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

OperationId: git/get-blob
Category: git / blobs


## RELATED LINKS

- [](https://docs.github.com/rest/git/blobs?apiVersion=2026-03-10#get-a-blob
https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitBlob.html)
- [https://docs.github.com/rest/git/blobs?apiVersion=2026-03-10#get-a-blob
https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitBlob.html]()
{% endraw %}
