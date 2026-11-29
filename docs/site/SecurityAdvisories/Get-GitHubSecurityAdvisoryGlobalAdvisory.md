---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryGlobalAdvisory.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecurityAdvisories
PlatyPS schema version: 2024-05-01
title: Get-GitHubSecurityAdvisoryGlobalAdvisory
---
{% raw %}

# Get-GitHubSecurityAdvisoryGlobalAdvisory

## SYNOPSIS

Get a global security advisory

## SYNTAX

### __AllParameterSets

```
Get-GitHubSecurityAdvisoryGlobalAdvisory [-GhsaId] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSecurityAdvisoryGlobalAdvisory

## DESCRIPTION

The Get-GitHubSecurityAdvisoryGlobalAdvisory cmdlet invokes the GET method of the /advisories/{ghsa_id} endpoint (Get a global security advisory)

Gets a global security advisory using its GitHub Security Advisory (GHSA) identifier.

Endpoint: GET /advisories/{ghsa_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /advisories/{ghsa_id}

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

### -GhsaId

The GHSA (GitHub Security Advisory) identifier of the advisory.

Path parameter [ ghsa_id ]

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

OperationId: security-advisories/get-global-advisory
Category: security-advisories / global-advisories


## RELATED LINKS

- [](https://docs.github.com/rest/security-advisories/global-advisories?apiVersion=2026-03-10#get-a-global-security-advisory
https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryGlobalAdvisory.html)
- [https://docs.github.com/rest/security-advisories/global-advisories?apiVersion=2026-03-10#get-a-global-security-advisory
https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryGlobalAdvisory.html]()
{% endraw %}
