---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeQuality/Get-GitHubCodeQualityFinding.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeQuality
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeQualityFinding
---
{% raw %}

# Get-GitHubCodeQualityFinding

## SYNOPSIS

Get a code quality finding

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeQualityFinding [-Owner] <string> [-Repo] <string> [-FindingNumber] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeQualityFinding

## DESCRIPTION

The Get-GitHubCodeQualityFinding cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-quality/findings/{finding_number} endpoint (Get a code quality finding)

Gets a single code quality finding.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

Endpoint: GET /repos/{owner}/{repo}/code-quality/findings/{finding_number}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodeQualityFinding -Owner 'octocat' -Repo 'Hello-World' -FindingNumber 1
```

Invokes GET /repos/{owner}/{repo}/code-quality/findings/{finding_number}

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

### -FindingNumber

The number that identifies a finding.

Path parameter [ finding_number ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: code-quality/get-finding
Category: code-quality / code-quality


## RELATED LINKS

- [](https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#get-a-code-quality-finding
https://celerium.github.io/Celerium.GitHub/site/CodeQuality/Get-GitHubCodeQualityFinding.html)
- [https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#get-a-code-quality-finding
https://celerium.github.io/Celerium.GitHub/site/CodeQuality/Get-GitHubCodeQualityFinding.html]()
{% endraw %}
