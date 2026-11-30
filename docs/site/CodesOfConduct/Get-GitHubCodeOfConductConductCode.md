---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodesOfConduct/Get-GitHubCodeOfConductConductCode.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodesOfConduct
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeOfConductConductCode
---
{% raw %}

# Get-GitHubCodeOfConductConductCode

## SYNOPSIS

Get a code of conduct

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeOfConductConductCode [-Key] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeOfConductConductCode

## DESCRIPTION

The Get-GitHubCodeOfConductConductCode cmdlet invokes the GET method of the /codes_of_conduct/{key} endpoint (Get a code of conduct)

Returns information about the specified GitHub code of conduct.

Endpoint: GET /codes_of_conduct/{key}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /codes_of_conduct/{key}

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

### -Key

The key value of the request

Path parameter [ key ]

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

OperationId: codes-of-conduct/get-conduct-code
Category: codes-of-conduct / codes-of-conduct


## RELATED LINKS

- [](https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-a-code-of-conduct
https://celerium.github.io/Celerium.GitHub/site/CodesOfConduct/Get-GitHubCodeOfConductConductCode.html)
- [https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-a-code-of-conduct
https://celerium.github.io/Celerium.GitHub/site/CodesOfConduct/Get-GitHubCodeOfConductConductCode.html]()
{% endraw %}
