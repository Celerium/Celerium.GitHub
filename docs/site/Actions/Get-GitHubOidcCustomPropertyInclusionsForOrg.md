---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomPropertyInclusionsForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubOidcCustomPropertyInclusionsForOrg
---
{% raw %}

# Get-GitHubOidcCustomPropertyInclusionsForOrg

## SYNOPSIS

List OIDC custom property inclusions for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubOidcCustomPropertyInclusionsForOrg [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOidcCustomPropertyInclusionsForOrg

## DESCRIPTION

The Get-GitHubOidcCustomPropertyInclusionsForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/oidc/customization/properties/repo endpoint (List OIDC custom property inclusions for an organization)

Lists the repository custom properties that are included in the OIDC token for repository actions in an organization.

OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/actions/oidc/customization/properties/repo
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubOidcCustomPropertyInclusionsForOrg -Org 'github'
```

Invokes GET /orgs/{org}/actions/oidc/customization/properties/repo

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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

OperationId: oidc/list-oidc-custom-property-inclusions-for-org
Category: actions / oidc


## RELATED LINKS

- [](https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomPropertyInclusionsForOrg.html)
- [https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomPropertyInclusionsForOrg.html]()
{% endraw %}
