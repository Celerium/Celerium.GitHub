---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMeta.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Meta
PlatyPS schema version: 2024-05-01
title: Get-GitHubMeta
---
{% raw %}

# Get-GitHubMeta

## SYNOPSIS

Get GitHub meta information

## SYNTAX

### __AllParameterSets

```
Get-GitHubMeta [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHMeta

## DESCRIPTION

The Get-GitHubMeta cmdlet invokes the GET method of the /meta endpoint (Get GitHub meta information)

Returns meta information about GitHub, including a list of GitHub's IP addresses.
For more information, see "About GitHub's IP addresses (https://docs.github.com/articles/about-github-s-ip-addresses/)."

The API's response also includes a list of GitHub's domain names, and the public keys used by GitHub to sign commits made through the web UI.

The values shown in the documentation's response are example values.
You must always query the API directly to get the latest values.
[!NOTE]
This endpoint returns both IPv4 and IPv6 addresses.
However, not all features support IPv6.
You should refer to the specific documentation for each feature to determine if IPv6 is supported.

Endpoint: GET /meta
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubMeta
```

Invokes GET /meta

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

OperationId: meta/get
Category: meta / meta


## RELATED LINKS

- [](https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-apiname-meta-information
https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMeta.html)
- [https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-apiname-meta-information
https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMeta.html]()
{% endraw %}
