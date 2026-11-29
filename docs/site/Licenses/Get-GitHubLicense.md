---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicense.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Licenses
PlatyPS schema version: 2024-05-01
title: Get-GitHubLicense
---
{% raw %}

# Get-GitHubLicense

## SYNOPSIS

Get a license

## SYNTAX

### __AllParameterSets

```
Get-GitHubLicense [-License] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHLicense

## DESCRIPTION

The Get-GitHubLicense cmdlet invokes the GET method of the /licenses/{license} endpoint (Get a license)

Gets information about a specific license.
For more information, see "Licensing a repository (https://docs.github.com/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository)."

Endpoint: GET /licenses/{license}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /licenses/{license}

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

### -License

The license value of the request

Path parameter [ license ]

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

OperationId: licenses/get
Category: licenses / licenses


## RELATED LINKS

- [](https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-a-license
https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicense.html)
- [https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-a-license
https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicense.html]()
{% endraw %}
