---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubRepositoryOrgRuleset.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryOrgRuleset
---
{% raw %}

# New-GitHubRepositoryOrgRuleset

## SYNOPSIS

Create an organization repository ruleset

## SYNTAX

### Default (Default)

```
New-GitHubRepositoryOrgRuleset [-Org] <string> -Name <string> -Enforcement <string>
 [-Target <string>] [-BypassActors <Object[]>] [-Conditions <Object>] [-Rules <Object[]>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubRepositoryOrgRuleset [-Org] <string> -Body <Object> [-Name <string>]
 [-Enforcement <string>] [-Target <string>] [-BypassActors <Object[]>] [-Conditions <Object>]
 [-Rules <Object[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryOrgRuleset

## DESCRIPTION

The New-GitHubRepositoryOrgRuleset cmdlet invokes the POST method of the /orgs/{org}/rulesets endpoint (Create an organization repository ruleset)

Create a repository ruleset for an organization.

Endpoint: POST /orgs/{org}/rulesets
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubRepositoryOrgRuleset -Org 'github' -Name 'super cool ruleset' -Enforcement 'disabled' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/rulesets

### EXAMPLE 2

```powershell
New-GitHubRepositoryOrgRuleset -Org 'github' -Body @{ name = 'super cool ruleset' }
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
- Name: Body
  Position: Named
  IsRequired: true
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

Required unless -Body is used

Allowed values:
'disabled', 'active', 'evaluate'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Name

The name of the ruleset.

Required unless -Body is used

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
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

### -Target

The target of the ruleset

Default value: branch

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/create-org-ruleset
Category: orgs / rules


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubRepositoryOrgRuleset.html)
- [https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubRepositoryOrgRuleset.html]()
{% endraw %}
