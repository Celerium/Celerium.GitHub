---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationArtifactStorageRecords.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationArtifactStorageRecords
---
{% raw %}

# Get-GitHubOrganizationArtifactStorageRecords

## SYNOPSIS

List artifact storage records

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationArtifactStorageRecords [-Org] <string> [-SubjectDigest] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationArtifactStorageRecords

## DESCRIPTION

The Get-GitHubOrganizationArtifactStorageRecords cmdlet invokes the GET method of the /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records endpoint (List artifact storage records)

List artifact storage records with a given subject digest for repositories owned by an organization.

Results are filtered by the authenticated user's permissions; records for repositories the user cannot read are omitted.
Fine-grained access tokens require the 'artifact-metadata:read' permission.

Endpoint: GET /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records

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

The parameter should be set to the attestation's subject's SHA256 digest, in the form 'sha256:HEX_DIGEST'.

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

OperationId: orgs/list-artifact-storage-records
Category: orgs / artifact-metadata


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-storage-records
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationArtifactStorageRecords.html)
- [https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-storage-records
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationArtifactStorageRecords.html]()
{% endraw %}
