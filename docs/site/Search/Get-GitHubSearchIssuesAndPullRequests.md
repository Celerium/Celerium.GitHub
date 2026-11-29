---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchIssuesAndPullRequests.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Search
PlatyPS schema version: 2024-05-01
title: Get-GitHubSearchIssuesAndPullRequests
---
{% raw %}

# Get-GitHubSearchIssuesAndPullRequests

## SYNOPSIS

Search issues and pull requests

## SYNTAX

### __AllParameterSets

```
Get-GitHubSearchIssuesAndPullRequests -Q <string> [-Sort <string>] [-Order <string>]
 [-PerPage <long>] [-Page <long>] [-AdvancedSearch <string>] [-SearchType <string>] [-AllResults]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSearchIssuesAndPullRequests

## DESCRIPTION

The Get-GitHubSearchIssuesAndPullRequests cmdlet invokes the GET method of the /search/issues endpoint (Search issues and pull requests)

Find issues by state and keyword.
This method returns up to 100 results per page (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api).

When searching for issues, you can get text match metadata for the issue title, issue body, and issue comment body fields when you pass the 'text-match' media type.
For more details about how to receive highlighted
search results, see Text match metadata (https://docs.github.com/rest/search/search#text-match-metadata).

For example, if you want to find the oldest unresolved Python bugs on Windows.
Your query might look something like this.

'q=windows+label:bug+language:python+state:open&sort=created&order=asc'

This query searches for the keyword 'windows', within any open issue that is labeled as 'bug'.
The search runs across repositories whose primary language is Python.
The results are sorted by creation date in ascending order, which means the oldest issues appear first in the search results.
[!NOTE]
For requests made by GitHub Apps with a user access token, you can't retrieve a combination of issues and pull requests in a single query.
Requests that don't include the 'is:issue' or 'is:pull-request' qualifier will receive an HTTP '422 Unprocessable Entity' response.
To get results for both issues and pull requests, you must send separate queries for issues and pull requests.
For more information about the 'is' qualifier, see "Searching only issues or pull requests (https://docs.github.com/github/searching-for-information-on-github/searching-issues-and-pull-requests#search-only-issues-or-pull-requests)."

Endpoint: GET /search/issues
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /search/issues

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

### -AdvancedSearch

Set to 'true' to use advanced search.
Example: 'http://api.github.com/search/issues?q={query}&advanced_search=true'

Query parameter [ advanced_search ]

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
See "Searching issues and pull requests (https://docs.github.com/search-github/searching-on-github/searching-issues-and-pull-requests)" for a detailed list of qualifiers.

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

### -SearchType

The type of search to perform on issues.
When not specified, the default is lexical search.

- 'semantic' - performs a pure semantic (vector) search using embedding-based understanding.
- 'hybrid' - combines semantic search with lexical search for best results.

Semantic and hybrid search require authentication and are rate limited to 10 requests per minute.
Only applies to issue searches ('/search/issues').

Query parameter [ search_type ]

Allowed values:
'semantic', 'hybrid'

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

### -Sort

Sorts the results of your query by the number of 'comments', 'reactions', 'reactions-+1', 'reactions--1', 'reactions-smile', 'reactions-thinking_face', 'reactions-heart', 'reactions-tada', or 'interactions'.
You can also sort results by how recently the items were 'created' or 'updated', Default: best match (https://docs.github.com/rest/search/search#ranking-search-results)

Query parameter [ sort ]

Allowed values:
'comments', 'reactions', 'reactions-+1', 'reactions--1', 'reactions-smile', 'reactions-thinking_face', 'reactions-heart', 'reactions-tada', 'interactions', 'created', 'updated'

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

OperationId: search/issues-and-pull-requests
Category: search / search


## RELATED LINKS

- [](https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-issues-and-pull-requests
https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchIssuesAndPullRequests.html)
- [https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-issues-and-pull-requests
https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchIssuesAndPullRequests.html]()
{% endraw %}
