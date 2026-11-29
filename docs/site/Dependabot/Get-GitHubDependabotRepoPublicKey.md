---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepoPublicKey.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Dependabot
PlatyPS schema version: 2024-05-01
title: Get-GitHubDependabotRepoPublicKey
---
{% raw %}

# Get-GitHubDependabotRepoPublicKey

## SYNOPSIS

Get a repository public key

## SYNTAX

### __AllParameterSets

```
Get-GitHubDependabotRepoPublicKey [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHDependabotRepoPublicKey

## DESCRIPTION

The Get-GitHubDependabotRepoPublicKey cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependabot/secrets/public-key endpoint (Get a repository public key)

Gets your public key, which you need to encrypt secrets.
You need to
encrypt a secret before you can create or update secrets.
Anyone with read access
to the repository can use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint if the repository is private.

Endpoint: GET /repos/{owner}/{repo}/dependabot/secrets/public-key
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubDependabotRepoPublicKey -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/dependabot/secrets/public-key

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

OperationId: dependabot/get-repo-public-key
Category: dependabot / secrets


## RELATED LINKS

- [](https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-a-repository-public-key
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepoPublicKey.html)
- [https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-a-repository-public-key
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepoPublicKey.html]()
{% endraw %}
