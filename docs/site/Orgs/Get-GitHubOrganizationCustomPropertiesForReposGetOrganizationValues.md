---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues
---
{% raw %}

# Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues

## SYNOPSIS

List custom property values for organization repositories

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues [-Org] <string>
 [-PerPage <long>] [-Page <long>] [-RepositoryQuery <string>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationCustomPropertiesForReposGetOrganizationValues

## DESCRIPTION

The Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues cmdlet invokes the GET method of the /orgs/{org}/properties/values endpoint (List custom property values for organization repositories)

Lists organization repositories with all of their custom property values.
Organization members can read these properties.

Endpoint: GET /orgs/{org}/properties/values
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues -Org 'github'
```

Invokes GET /orgs/{org}/properties/values

### EXAMPLE 2

```powershell
Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues -Org 'github' -AllResults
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

### -RepositoryQuery

Finds repositories in the organization with a query containing one or more search keywords and qualifiers.
Qualifiers allow you to limit your search to specific areas of GitHub.
The REST API supports the same qualifiers as the web interface for GitHub.
To learn more about the format of the query, see Constructing a search query (https://docs.github.com/rest/search/search#constructing-a-search-query).
See "Searching for repositories (https://docs.github.com/articles/searching-for-repositories/)" for a detailed list of qualifiers.

Query parameter [ repository_query ]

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

OperationId: orgs/custom-properties-for-repos-get-organization-values
Category: orgs / custom-properties


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#list-custom-property-values-for-organization-repositories
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues.html)
- [https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#list-custom-property-values-for-organization-repositories
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues.html]()
{% endraw %}
