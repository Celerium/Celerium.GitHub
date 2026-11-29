---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomPropertyInclusionsForEnterprise.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubOidcCustomPropertyInclusionsForEnterprise
---
{% raw %}

# Get-GitHubOidcCustomPropertyInclusionsForEnterprise

## SYNOPSIS

List OIDC custom property inclusions for an enterprise

## SYNTAX

### __AllParameterSets

```
Get-GitHubOidcCustomPropertyInclusionsForEnterprise [-Enterprise] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOidcCustomPropertyInclusionsForEnterprise

## DESCRIPTION

The Get-GitHubOidcCustomPropertyInclusionsForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/actions/oidc/customization/properties/repo endpoint (List OIDC custom property inclusions for an enterprise)

Lists the repository custom properties that are included in the OIDC token for repository actions in an enterprise.

OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

Endpoint: GET /enterprises/{enterprise}/actions/oidc/customization/properties/repo
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /enterprises/{enterprise}/actions/oidc/customization/properties/repo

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

### -Enterprise

The slug version of the enterprise name.

Path parameter [ enterprise ]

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

OperationId: oidc/list-oidc-custom-property-inclusions-for-enterprise
Category: actions / oidc
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomPropertyInclusionsForEnterprise.html)
- [https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomPropertyInclusionsForEnterprise.html]()
{% endraw %}
