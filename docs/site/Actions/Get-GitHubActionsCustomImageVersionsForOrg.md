---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCustomImageVersionsForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsCustomImageVersionsForOrg
---
{% raw %}

# Get-GitHubActionsCustomImageVersionsForOrg

## SYNOPSIS

List image versions of a custom image for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsCustomImageVersionsForOrg [-Org] <string> [-ImageDefinitionId] <long>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsCustomImageVersionsForOrg

## DESCRIPTION

The Get-GitHubActionsCustomImageVersionsForOrg cmdlet invokes the GET method of the /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions endpoint (List image versions of a custom image for an organization)

List image versions of a custom image for an organization.

OAuth tokens and personal access tokens (classic) need the 'manage_runners:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsCustomImageVersionsForOrg -Org 'github' -ImageDefinitionId 1
```

Invokes GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions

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

### -ImageDefinitionId

Image definition ID of custom image

Path parameter [ image_definition_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: actions/list-custom-image-versions-for-org
Category: actions / hosted-runners


## RELATED LINKS

- [](https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-image-versions-of-a-custom-image-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCustomImageVersionsForOrg.html)
- [https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-image-versions-of-a-custom-image-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCustomImageVersionsForOrg.html]()
{% endraw %}
