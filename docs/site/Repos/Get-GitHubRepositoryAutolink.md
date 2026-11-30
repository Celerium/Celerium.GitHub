---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryAutolink.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryAutolink
---
{% raw %}

# Get-GitHubRepositoryAutolink

## SYNOPSIS

Get an autolink reference of a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryAutolink [-Owner] <string> [-Repo] <string> [-AutolinkId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryAutolink

## DESCRIPTION

The Get-GitHubRepositoryAutolink cmdlet invokes the GET method of the /repos/{owner}/{repo}/autolinks/{autolink_id} endpoint (Get an autolink reference of a repository)

This returns a single autolink reference by ID that was configured for the given repository.

Information about autolinks are only available to repository administrators.

Endpoint: GET /repos/{owner}/{repo}/autolinks/{autolink_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryAutolink -Owner 'octocat' -Repo 'Hello-World' -AutolinkId 1
```

Invokes GET /repos/{owner}/{repo}/autolinks/{autolink_id}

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

### -AutolinkId

The unique identifier of the autolink.

Path parameter [ autolink_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/get-autolink
Category: repos / autolinks


## RELATED LINKS

- [](https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-an-autolink-reference-of-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryAutolink.html)
- [https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-an-autolink-reference-of-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryAutolink.html]()
{% endraw %}
