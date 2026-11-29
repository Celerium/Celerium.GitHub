---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRuleSuite.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryRepoRuleSuite
---
{% raw %}

# Get-GitHubRepositoryRepoRuleSuite

## SYNOPSIS

Get a repository rule suite

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryRepoRuleSuite [-Owner] <string> [-Repo] <string> [-RuleSuiteId] <long>
 [-IncludeMetadata] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryRepoRuleSuite

## DESCRIPTION

The Get-GitHubRepositoryRepoRuleSuite cmdlet invokes the GET method of the /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id} endpoint (Get a repository rule suite)

Gets information about a suite of rule evaluations from within a repository.
For more information, see "Managing rulesets for a repository (https://docs.github.com/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/managing-rulesets-for-a-repository#viewing-insights-for-rulesets)."

Endpoint: GET /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryRepoRuleSuite -Owner 'octocat' -Repo 'Hello-World' -RuleSuiteId 1
```

Invokes GET /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}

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

### -IncludeMetadata

When set to 'true', the response will include additional metadata for pull request and required status check rule evaluation.
Results are capped at 50 entries.

Query parameter [ include_metadata ]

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

### -RuleSuiteId

The unique identifier of the rule suite result.
To get this ID, you can use GET /repos/{owner}/{repo}/rulesets/rule-suites (https://docs.github.com/rest/repos/rule-suites#list-repository-rule-suites)
for repositories and GET /orgs/{org}/rulesets/rule-suites (https://docs.github.com/rest/orgs/rule-suites#list-organization-rule-suites)
for organizations.

Path parameter [ rule_suite_id ]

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

OperationId: repos/get-repo-rule-suite
Category: repos / rule-suites


## RELATED LINKS

- [](https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#get-a-repository-rule-suite
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRuleSuite.html)
- [https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#get-a-repository-rule-suite
https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRuleSuite.html]()
{% endraw %}
