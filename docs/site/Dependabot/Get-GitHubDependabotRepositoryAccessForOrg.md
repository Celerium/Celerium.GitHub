---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryAccessForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Dependabot
PlatyPS schema version: 2024-05-01
title: Get-GitHubDependabotRepositoryAccessForOrg
---
{% raw %}

# Get-GitHubDependabotRepositoryAccessForOrg

## SYNOPSIS

Lists the repositories Dependabot can access in an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubDependabotRepositoryAccessForOrg [-Org] <string> [-Page <long>] [-PerPage <long>]
 [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHDependabotRepositoryAccessForOrg

## DESCRIPTION

The Get-GitHubDependabotRepositoryAccessForOrg cmdlet invokes the GET method of the /orgs/{org}/dependabot/repository-access endpoint (Lists the repositories Dependabot can access in an organization)

Lists repositories that organization admins have allowed Dependabot to access when updating dependencies.
[!NOTE]
This operation supports both server-to-server and user-to-server access.
Unauthorized users will not see the existence of this endpoint.

Endpoint: GET /orgs/{org}/dependabot/repository-access
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubDependabotRepositoryAccessForOrg -Org 'github'
```

Invokes GET /orgs/{org}/dependabot/repository-access

### EXAMPLE 2

```powershell
Get-GitHubDependabotRepositoryAccessForOrg -Org 'github' -AllResults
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

OperationId: dependabot/repository-access-for-org
Category: dependabot / repository-access


## RELATED LINKS

- [](https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryAccessForOrg.html)
- [https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryAccessForOrg.html]()
{% endraw %}
