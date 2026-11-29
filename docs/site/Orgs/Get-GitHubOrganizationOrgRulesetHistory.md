---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRulesetHistory.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationOrgRulesetHistory
---
{% raw %}

# Get-GitHubOrganizationOrgRulesetHistory

## SYNOPSIS

Get organization ruleset history

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationOrgRulesetHistory [-Org] <string> [-RulesetId] <long> [-PerPage <long>]
 [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationOrgRulesetHistory

## DESCRIPTION

The Get-GitHubOrganizationOrgRulesetHistory cmdlet invokes the GET method of the /orgs/{org}/rulesets/{ruleset_id}/history endpoint (Get organization ruleset history)

Get the history of an organization ruleset.

Endpoint: GET /orgs/{org}/rulesets/{ruleset_id}/history
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationOrgRulesetHistory -Org 'github' -RulesetId 1
```

Invokes GET /orgs/{org}/rulesets/{ruleset_id}/history

### EXAMPLE 2

```powershell
Get-GitHubOrganizationOrgRulesetHistory -Org 'github' -RulesetId 1 -AllResults
```

Returns the items of every page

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

### -AllResults

Follows the pagination links & returns the items of every page.
100 items are requested per page unless the per page parameter is used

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

### -Page

The page number of the results to fetch.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ page ]

Default value: 1

```yaml
Type: System.Int64
DefaultValue: 0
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

### -PerPage

The number of results per page (max 100).
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ per_page ]

Default value: 30

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: orgs/get-org-ruleset-history
Category: orgs / rules


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-history
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRulesetHistory.html)
- [https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-history
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRulesetHistory.html]()
{% endraw %}
