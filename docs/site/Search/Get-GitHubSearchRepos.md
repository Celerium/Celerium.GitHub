---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchRepos.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Search
PlatyPS schema version: 2024-05-01
title: Get-GitHubSearchRepos
---
{% raw %}

# Get-GitHubSearchRepos

## SYNOPSIS

Search repositories

## SYNTAX

### __AllParameterSets

```
Get-GitHubSearchRepos -Q <string> [-Sort <string>] [-Order <string>] [-PerPage <long>]
 [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSearchRepos

## DESCRIPTION

The Get-GitHubSearchRepos cmdlet invokes the GET method of the /search/repositories endpoint (Search repositories)

Find repositories via various criteria.
This method returns up to 100 results per page (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api).

When searching for repositories, you can get text match metadata for the name and description fields when you pass the 'text-match' media type.
For more details about how to receive highlighted search results, see Text match metadata (https://docs.github.com/rest/search/search#text-match-metadata).

For example, if you want to search for popular Tetris repositories written in assembly code, your query might look like this:

'q=tetris+language:assembly&sort=stars&order=desc'

This query searches for repositories with the word 'tetris' in the name, the description, or the README.
The results are limited to repositories where the primary language is assembly.
The results are sorted by stars in descending order, so that the most popular repositories appear first in the search results.

Endpoint: GET /search/repositories
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /search/repositories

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

### -Order

Determines whether the first search result returned is the highest number of matches ('desc') or lowest number of matches ('asc').
This parameter is ignored unless you provide 'sort'.

Query parameter [ order ]

Default value: desc

Allowed values:
'desc', 'asc'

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

### -Q

The query contains one or more search keywords and qualifiers.
Qualifiers allow you to limit your search to specific areas of GitHub.
The REST API supports the same qualifiers as the web interface for GitHub.
To learn more about the format of the query, see Constructing a search query (https://docs.github.com/rest/search/search#constructing-a-search-query).
See "Searching for repositories (https://docs.github.com/articles/searching-for-repositories/)" for a detailed list of qualifiers.

Query parameter [ q ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Sort

Sorts the results of your query by number of 'stars', 'forks', or 'help-wanted-issues' or how recently the items were 'updated'.
Default: best match (https://docs.github.com/rest/search/search#ranking-search-results)

Query parameter [ sort ]

Allowed values:
'stars', 'forks', 'help-wanted-issues', 'updated'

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: search/repos
Category: search / search


## RELATED LINKS

- [](https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-repositories
https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchRepos.html)
- [https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-repositories
https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchRepos.html]()
{% endraw %}
