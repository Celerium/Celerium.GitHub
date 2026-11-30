---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRuleset.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryRepoRuleset
---
{% raw %}

# Get-GitHubRepositoryRepoRuleset

## SYNOPSIS

Get a repository ruleset

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryRepoRuleset [-Owner] <string> [-Repo] <string> [-RulesetId] <long>
 [-IncludesParents] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryRepoRuleset

## DESCRIPTION

The Get-GitHubRepositoryRepoRuleset cmdlet invokes the GET method of the /repos/{owner}/{repo}/rulesets/{ruleset_id} endpoint (Get a repository ruleset)

Get a ruleset for a repository.

Note: To prevent leaking sensitive information, the 'bypass_actors' property is only returned if the user
making the API request has write access to the ruleset.

Endpoint: GET /repos/{owner}/{repo}/rulesets/{ruleset_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryRepoRuleset -Owner 'octocat' -Repo 'Hello-World' -RulesetId 1
```

Invokes GET /repos/{owner}/{repo}/rulesets/{ruleset_id}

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

### -IncludesParents

Include rulesets configured at higher levels that apply to this repository

Query parameter [ includes_parents ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -RulesetId

The ID of the ruleset.

Path parameter [ ruleset_id ]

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

OperationId: repos/get-repo-ruleset
Category: repos / rules


## RELATED LINKS

- [](https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-a-repository-ruleset
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRuleset.html)
- [https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-a-repository-ruleset
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRuleset.html]()
{% endraw %}
