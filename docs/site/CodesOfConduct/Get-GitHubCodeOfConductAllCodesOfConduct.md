---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodesOfConduct/Get-GitHubCodeOfConductAllCodesOfConduct.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodesOfConduct
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeOfConductAllCodesOfConduct
---
{% raw %}

# Get-GitHubCodeOfConductAllCodesOfConduct

## SYNOPSIS

Get all codes of conduct

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeOfConductAllCodesOfConduct [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeOfConductAllCodesOfConduct

## DESCRIPTION

The Get-GitHubCodeOfConductAllCodesOfConduct cmdlet invokes the GET method of the /codes_of_conduct endpoint (Get all codes of conduct)

Returns array of all GitHub's codes of conduct.

Endpoint: GET /codes_of_conduct
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodeOfConductAllCodesOfConduct
```

Invokes GET /codes_of_conduct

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

OperationId: codes-of-conduct/get-all-codes-of-conduct
Category: codes-of-conduct / codes-of-conduct


## RELATED LINKS

- [](https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-all-codes-of-conduct
https://celerium.github.io/Celerium.GitHub/site/CodesOfConduct/Get-GitHubCodeOfConductAllCodesOfConduct.html)
- [https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-all-codes-of-conduct
https://celerium.github.io/Celerium.GitHub/site/CodesOfConduct/Get-GitHubCodeOfConductAllCodesOfConduct.html]()
{% endraw %}
