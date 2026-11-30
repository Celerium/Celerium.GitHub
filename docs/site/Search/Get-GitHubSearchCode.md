---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchCode.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Search
PlatyPS schema version: 2024-05-01
title: Get-GitHubSearchCode
---
{% raw %}

# Get-GitHubSearchCode

## SYNOPSIS

Search code

## SYNTAX

### __AllParameterSets

```
Get-GitHubSearchCode -Q <string> [-Sort <string>] [-Order <string>] [-PerPage <long>] [-Page <long>]
 [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSearchCode

## DESCRIPTION

The Get-GitHubSearchCode cmdlet invokes the GET method of the /search/code endpoint (Search code)

Searches for query terms inside of a file.
This method returns up to 100 results per page (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api).

When searching for code, you can get text match metadata for the file content and file path fields when you pass the 'text-match' media type.
For more details about how to receive highlighted search results, see Text match metadata (https://docs.github.com/rest/search/search#text-match-metadata).

For example, if you want to find the definition of the 'addClass' function inside jQuery (https://github.com/jquery/jquery) repository, your query would look something like this:

'q=addClass+in:file+language:js+repo:jquery/jquery'

This query searches for the keyword 'addClass' within a file's contents.
The query limits the search to files where the language is JavaScript in the 'jquery/jquery' repository.

Considerations for code search:

Due to the complexity of searching code, there are a few restrictions on how searches are performed:

- Only the _default branch_ is considered.
In most cases, this will be the 'master' branch.
- Only files smaller than 384 KB are searchable.
- You must always include at least one search term when searching source code.
For example, searching for 'language:go' (https://github.com/search?utf8=%E2%9C%93&q=language%3Ago&type=Code) is not valid, while 'amazing
language:go' (https://github.com/search?utf8=%E2%9C%93&q=amazing+language%3Ago&type=Code) is.

This endpoint requires you to authenticate and limits you to 10 requests per minute.

Endpoint: GET /search/code
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /search/code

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

This field is closing down.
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
See "Searching code (https://docs.github.com/search-github/searching-on-github/searching-code)" for a detailed list of qualifiers.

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

This field is closing down.
Sorts the results of your query.
Can only be 'indexed', which indicates how recently a file has been indexed by the GitHub search infrastructure.
Default: best match (https://docs.github.com/rest/search/search#ranking-search-results)

Query parameter [ sort ]

Allowed values:
'indexed'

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

OperationId: search/code
Category: search / search


## RELATED LINKS

- [](https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-code
https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchCode.html)
- [https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-code
https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchCode.html]()
{% endraw %}
