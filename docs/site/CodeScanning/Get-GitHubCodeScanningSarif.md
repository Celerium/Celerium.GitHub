---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningSarif.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeScanning
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeScanningSarif
---
{% raw %}

# Get-GitHubCodeScanningSarif

## SYNOPSIS

Get information about a SARIF upload

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeScanningSarif [-Owner] <string> [-Repo] <string> [-SarifId] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeScanningSarif

## DESCRIPTION

The Get-GitHubCodeScanningSarif cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-scanning/sarifs/{sarif_id} endpoint (Get information about a SARIF upload)

Gets information about a SARIF upload, including the status and the URL of the analysis that was uploaded so that you can retrieve details of the analysis.
For more information, see "Get a code scanning analysis for a repository (/rest/code-scanning/code-scanning#get-a-code-scanning-analysis-for-a-repository)."
OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

Endpoint: GET /repos/{owner}/{repo}/code-scanning/sarifs/{sarif_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/code-scanning/sarifs/{sarif_id}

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

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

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

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

```yaml
Type: System.String
DefaultValue: ''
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

### -SarifId

The SARIF ID obtained after uploading.

Path parameter [ sarif_id ]

```yaml
Type: System.String
DefaultValue: ''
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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: code-scanning/get-sarif
Category: code-scanning / code-scanning


## RELATED LINKS

- [](https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-information-about-a-sarif-upload
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningSarif.html)
- [https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-information-about-a-sarif-upload
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningSarif.html]()
{% endraw %}
