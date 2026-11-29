---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryCheckAutomatedSecurityFixes.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryCheckAutomatedSecurityFixes
---
{% raw %}

# Get-GitHubRepositoryCheckAutomatedSecurityFixes

## SYNOPSIS

Check if Dependabot security updates are enabled for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryCheckAutomatedSecurityFixes [-Owner] <string> [-Repo] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryCheckAutomatedSecurityFixes

## DESCRIPTION

The Get-GitHubRepositoryCheckAutomatedSecurityFixes cmdlet invokes the GET method of the /repos/{owner}/{repo}/automated-security-fixes endpoint (Check if Dependabot security updates are enabled for a repository)

Shows whether Dependabot security updates are enabled, disabled or paused for a repository.
The authenticated user must have admin read access to the repository.
For more information, see "Configuring Dependabot security updates (https://docs.github.com/articles/configuring-automated-security-fixes)".

Endpoint: GET /repos/{owner}/{repo}/automated-security-fixes
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryCheckAutomatedSecurityFixes -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/automated-security-fixes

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

OperationId: repos/check-automated-security-fixes
Category: repos / repos


## RELATED LINKS

- [](https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-dependabot-security-updates-are-enabled-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryCheckAutomatedSecurityFixes.html)
- [https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-dependabot-security-updates-are-enabled-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryCheckAutomatedSecurityFixes.html]()
{% endraw %}
