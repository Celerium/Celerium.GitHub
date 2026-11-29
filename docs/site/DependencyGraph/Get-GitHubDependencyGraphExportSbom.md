---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphExportSbom.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: DependencyGraph
PlatyPS schema version: 2024-05-01
title: Get-GitHubDependencyGraphExportSbom
---
{% raw %}

# Get-GitHubDependencyGraphExportSbom

## SYNOPSIS

Export a software bill of materials (SBOM) for a repository.

## SYNTAX

### __AllParameterSets

```
Get-GitHubDependencyGraphExportSbom [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHDependencyGraphExportSbom

## DESCRIPTION

The Get-GitHubDependencyGraphExportSbom cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependency-graph/sbom endpoint (Export a software bill of materials (SBOM) for a repository.)

[!WARNING]
Closing down notice: This operation is closing down and will not be accessible after November 13, 2026.
Please migrate to the asynchronous flow.
Use "Request generation of a software bill of materials (SBOM) for a repository (https://docs.github.com/rest/dependency-graph/sboms#request-generation-of-a-software-bill-of-materials-sbom-for-a-repository)" to trigger the report, then "Fetch a software bill of materials (SBOM) for a repository (https://docs.github.com/rest/dependency-graph/sboms#fetch-a-software-bill-of-materials-sbom-for-a-repository)" to retrieve it.
For more information, see the changelog (https://github.blog/changelog/2026-05-12-synchronous-sbom-api-deprecated/).

Exports the software bill of materials (SBOM) for a repository in SPDX JSON format.

Endpoint: GET /repos/{owner}/{repo}/dependency-graph/sbom
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubDependencyGraphExportSbom -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/dependency-graph/sbom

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

OperationId: dependency-graph/export-sbom
Category: dependency-graph / sboms
Deprecated: this endpoint is deprecated by GitHub


## RELATED LINKS

- [](https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#export-a-software-bill-of-materials-sbom-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphExportSbom.html)
- [https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#export-a-software-bill-of-materials-sbom-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphExportSbom.html]()
{% endraw %}
