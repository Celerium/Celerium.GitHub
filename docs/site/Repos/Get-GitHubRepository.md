---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepository.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepository
---
{% raw %}

# Get-GitHubRepository

## SYNOPSIS

Get a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepository [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepository

## DESCRIPTION

The Get-GitHubRepository cmdlet invokes the GET method of the /repos/{owner}/{repo} endpoint (Get a repository)

The 'parent' and 'source' objects are present when the repository is a fork.
'parent' is the repository this repository was forked from, 'source' is the ultimate source for the network.

When present and non-empty, 'temp_clone_token' is a temporary credential for read-only Git access to this repository.
It expires five minutes after generation and cannot be used to push changes.
Treat this value as sensitive and avoid recording it in logs.
[!NOTE]
- In order to see the 'security_and_analysis' block for a repository you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository.
For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."
- To view merge-related settings, you must have the 'contents:read' and 'contents:write' permissions.

Endpoint: GET /repos/{owner}/{repo}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepository -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}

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

OperationId: repos/get
Category: repos / repos


## RELATED LINKS

- [](https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepository.html)
- [https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepository.html]()
{% endraw %}
