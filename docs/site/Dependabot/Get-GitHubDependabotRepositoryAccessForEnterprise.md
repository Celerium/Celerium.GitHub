---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryAccessForEnterprise.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Dependabot
PlatyPS schema version: 2024-05-01
title: Get-GitHubDependabotRepositoryAccessForEnterprise
---
{% raw %}

# Get-GitHubDependabotRepositoryAccessForEnterprise

## SYNOPSIS

Lists the repositories Dependabot can access in an enterprise

## SYNTAX

### __AllParameterSets

```
Get-GitHubDependabotRepositoryAccessForEnterprise [-Enterprise] <string> [-Page <long>]
 [-PerPage <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHDependabotRepositoryAccessForEnterprise

## DESCRIPTION

The Get-GitHubDependabotRepositoryAccessForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/dependabot/repository-access endpoint (Lists the repositories Dependabot can access in an enterprise)

Lists repositories that enterprise admins have allowed Dependabot to access when updating dependencies across organizations in the enterprise.

The authenticated user must be an enterprise owner to use this endpoint.

Endpoint: GET /enterprises/{enterprise}/dependabot/repository-access
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /enterprises/{enterprise}/dependabot/repository-access

### EXAMPLE 2

```powershell
' -AllResults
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

### -Enterprise

The slug version of the enterprise name.

Path parameter [ enterprise ]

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

The page number of results to fetch.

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

Number of results per page.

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

OperationId: dependabot/repository-access-for-enterprise
Category: dependabot / repository-access
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryAccessForEnterprise.html)
- [https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryAccessForEnterprise.html]()
{% endraw %}
