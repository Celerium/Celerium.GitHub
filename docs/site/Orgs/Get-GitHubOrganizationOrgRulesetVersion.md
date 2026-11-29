---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRulesetVersion.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationOrgRulesetVersion
---
{% raw %}

# Get-GitHubOrganizationOrgRulesetVersion

## SYNOPSIS

Get organization ruleset version

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationOrgRulesetVersion [-Org] <string> [-RulesetId] <long> [-VersionId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationOrgRulesetVersion

## DESCRIPTION

The Get-GitHubOrganizationOrgRulesetVersion cmdlet invokes the GET method of the /orgs/{org}/rulesets/{ruleset_id}/history/{version_id} endpoint (Get organization ruleset version)

Get a version of an organization ruleset.

Endpoint: GET /orgs/{org}/rulesets/{ruleset_id}/history/{version_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationOrgRulesetVersion -Org 'github' -RulesetId 1 -VersionId 1
```

Invokes GET /orgs/{org}/rulesets/{ruleset_id}/history/{version_id}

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

### -VersionId

The ID of the version

Path parameter [ version_id ]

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

OperationId: orgs/get-org-ruleset-version
Category: orgs / rules


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-version
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRulesetVersion.html)
- [https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-version
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRulesetVersion.html]()
{% endraw %}
