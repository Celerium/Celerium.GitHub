---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistRevision.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Gists
PlatyPS schema version: 2024-05-01
title: Get-GitHubGistRevision
---
{% raw %}

# Get-GitHubGistRevision

## SYNOPSIS

Get a gist revision

## SYNTAX

### __AllParameterSets

```
Get-GitHubGistRevision [-GistId] <string> [-Sha] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHGistRevision

## DESCRIPTION

The Get-GitHubGistRevision cmdlet invokes the GET method of the /gists/{gist_id}/{sha} endpoint (Get a gist revision)

Gets a specified gist revision.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

- 'application/vnd.github.raw+json': Returns the raw markdown.
This is the default if you do not pass any specific media type.

Endpoint: GET /gists/{gist_id}/{sha}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Sha '<sha>'
```

Invokes GET /gists/{gist_id}/{sha}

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

### -GistId

The unique identifier of the gist.

Path parameter [ gist_id ]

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

### -Sha

The sha value of the request

Path parameter [ sha ]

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

OperationId: gists/get-revision
Category: gists / gists
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#get-a-gist-revision
https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistRevision.html)
- [https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#get-a-gist-revision
https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistRevision.html]()
{% endraw %}
