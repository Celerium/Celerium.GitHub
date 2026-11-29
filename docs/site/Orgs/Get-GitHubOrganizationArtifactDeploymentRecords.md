---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationArtifactDeploymentRecords.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationArtifactDeploymentRecords
---
{% raw %}

# Get-GitHubOrganizationArtifactDeploymentRecords

## SYNOPSIS

List artifact deployment records

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationArtifactDeploymentRecords [-Org] <string> [-SubjectDigest] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationArtifactDeploymentRecords

## DESCRIPTION

The Get-GitHubOrganizationArtifactDeploymentRecords cmdlet invokes the GET method of the /orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records endpoint (List artifact deployment records)

List deployment records for an artifact metadata associated with an organization.

Endpoint: GET /orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records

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

### -SubjectDigest

The SHA256 digest of the artifact, in the form 'sha256:HEX_DIGEST'.

Path parameter [ subject_digest ]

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

OperationId: orgs/list-artifact-deployment-records
Category: orgs / artifact-metadata


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-deployment-records
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationArtifactDeploymentRecords.html)
- [https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-deployment-records
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationArtifactDeploymentRecords.html]()
{% endraw %}
