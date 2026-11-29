---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleset.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryOrgRuleset
---
{% raw %}

# Get-GitHubRepositoryOrgRuleset

## SYNOPSIS

Get an organization repository ruleset

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryOrgRuleset [-Org] <string> [-RulesetId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryOrgRuleset

## DESCRIPTION

The Get-GitHubRepositoryOrgRuleset cmdlet invokes the GET method of the /orgs/{org}/rulesets/{ruleset_id} endpoint (Get an organization repository ruleset)

Get a repository ruleset for an organization.

Note: To prevent leaking sensitive information, the 'bypass_actors' property is only returned if the user
making the API request has write access to the ruleset.

Endpoint: GET /orgs/{org}/rulesets/{ruleset_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryOrgRuleset -Org 'github' -RulesetId 1
```

Invokes GET /orgs/{org}/rulesets/{ruleset_id}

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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

OperationId: repos/get-org-ruleset
Category: orgs / rules


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-an-organization-repository-ruleset
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleset.html)
- [https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-an-organization-repository-ruleset
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleset.html]()
{% endraw %}
