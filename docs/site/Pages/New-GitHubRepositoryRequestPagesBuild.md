---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pages/New-GitHubRepositoryRequestPagesBuild.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pages
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryRequestPagesBuild
---
{% raw %}

# New-GitHubRepositoryRequestPagesBuild

## SYNOPSIS

Request a GitHub Pages build

## SYNTAX

### __AllParameterSets

```
New-GitHubRepositoryRequestPagesBuild [-Owner] <string> [-Repo] <string> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryRequestPagesBuild

## DESCRIPTION

The New-GitHubRepositoryRequestPagesBuild cmdlet invokes the POST method of the /repos/{owner}/{repo}/pages/builds endpoint (Request a GitHub Pages build)

You can request that your site be built from the latest revision on the default branch.
This has the same effect as pushing a commit to your default branch, but does not require an additional commit.
Manually triggering page builds can be helpful when diagnosing build warnings and failures.

Build requests are limited to one concurrent build per repository and one concurrent build per requester.
If you request a build while another is still in progress, the second request will be queued until the first completes.

Endpoint: POST /repos/{owner}/{repo}/pages/builds
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubRepositoryRequestPagesBuild -Owner 'octocat' -Repo 'Hello-World'
```

Invokes POST /repos/{owner}/{repo}/pages/builds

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

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

OperationId: repos/request-pages-build
Category: pages / pages


## RELATED LINKS

- [](https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#request-a-apiname-pages-build
https://celerium.github.io/Celerium.GitHub/site/Pages/New-GitHubRepositoryRequestPagesBuild.html)
- [https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#request-a-apiname-pages-build
https://celerium.github.io/Celerium.GitHub/site/Pages/New-GitHubRepositoryRequestPagesBuild.html]()
{% endraw %}
