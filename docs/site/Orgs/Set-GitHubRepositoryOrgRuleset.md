---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubRepositoryOrgRuleset.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Set-GitHubRepositoryOrgRuleset
---
{% raw %}

# Set-GitHubRepositoryOrgRuleset

## SYNOPSIS

Update an organization repository ruleset

## SYNTAX

### __AllParameterSets

```
Set-GitHubRepositoryOrgRuleset [-Org] <string> [-RulesetId] <long> [-Name <string>]
 [-Target <string>] [-Enforcement <string>] [-BypassActors <Object[]>] [-Conditions <Object>]
 [-Rules <Object[]>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetRepositoryOrgRuleset

## DESCRIPTION

The Set-GitHubRepositoryOrgRuleset cmdlet invokes the PUT method of the /orgs/{org}/rulesets/{ruleset_id} endpoint (Update an organization repository ruleset)

Update a ruleset for an organization.

Endpoint: PUT /orgs/{org}/rulesets/{ruleset_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubRepositoryOrgRuleset -Org 'github' -RulesetId 1
```

Invokes PUT /orgs/{org}/rulesets/{ruleset_id}

### EXAMPLE 2

```powershell
Set-GitHubRepositoryOrgRuleset -Org 'github' -RulesetId 1 -Body @{ name = 'super cool ruleset' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values
Request body

```yaml
Type: System.Object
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

### -BypassActors

The actors that can bypass the rules in this ruleset

Body property [ bypass_actors ]

```yaml
Type: System.Object[]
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

### -Conditions

Conditions for an organization ruleset.
The branch and tag rulesets conditions object should contain both 'repository_name' and 'ref_name' properties, or both 'repository_id' and 'ref_name' properties, or both 'repository_property' and 'ref_name' properties.
The push rulesets conditions object does not require the 'ref_name' property.
For repository policy rulesets, the conditions object should only contain the 'repository_name', the 'repository_id', or the 'repository_property'.

```yaml
Type: System.Object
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

### -Enforcement

The enforcement level of the ruleset.
'evaluate' allows admins to test rules before enforcing them.
Admins can view insights on the Rule Insights page ('evaluate' is only available with GitHub Enterprise).

Allowed values:
'disabled', 'active', 'evaluate'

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

### -Name

The name of the ruleset.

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

### -Rules

An array of rules within the ruleset.

```yaml
Type: System.Object[]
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

### -Target

The target of the ruleset

Allowed values:
'branch', 'tag', 'push', 'repository'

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/update-org-ruleset
Category: orgs / rules


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#update-an-organization-repository-ruleset
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubRepositoryOrgRuleset.html)
- [https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#update-an-organization-repository-ruleset
https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubRepositoryOrgRuleset.html]()
{% endraw %}
