---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphFetchSbomReport.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: DependencyGraph
PlatyPS schema version: 2024-05-01
title: Get-GitHubDependencyGraphFetchSbomReport
---
{% raw %}

# Get-GitHubDependencyGraphFetchSbomReport

## SYNOPSIS

Fetch a software bill of materials (SBOM) for a repository.

## SYNTAX

### __AllParameterSets

```
Get-GitHubDependencyGraphFetchSbomReport [-Owner] <string> [-Repo] <string> [-SbomUuid] <string>
 [-OutFile <string>] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHDependencyGraphFetchSbomReport

## DESCRIPTION

The Get-GitHubDependencyGraphFetchSbomReport cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid} endpoint (Fetch a software bill of materials (SBOM) for a repository.)

Fetches a previously generated software bill of materials (SBOM) for a repository.
When the SBOM is ready, the response is a 302 redirect to a temporary download URL for the SBOM in SPDX JSON format.
The generated SBOM report may be retained for up to one week from the original request.
The temporary download URL returned by this endpoint expires separately, and its expiry is set when the fetch request is made.

Endpoint: GET /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}

### EXAMPLE 2

```powershell
' -OutFile '.\download.bin'
```

Saves the downloaded content to a file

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

### -OutFile

The path of the file the downloaded content is saved to.
A file info object is returned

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

### -SbomUuid

The unique identifier of the SBOM export.

Path parameter [ sbom_uuid ]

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

OperationId: dependency-graph/fetch-sbom-report
Category: dependency-graph / sboms


## RELATED LINKS

- [](https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#fetch-a-software-bill-of-materials-sbom-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphFetchSbomReport.html)
- [https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#fetch-a-software-bill-of-materials-sbom-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphFetchSbomReport.html]()
{% endraw %}
