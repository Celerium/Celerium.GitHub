---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationClusterDeploymentRecordsJob.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: Get-GitHubOrganizationClusterDeploymentRecordsJob
---
{% raw %}

# Get-GitHubOrganizationClusterDeploymentRecordsJob

## SYNOPSIS

Get cluster deployment records job status

## SYNTAX

### __AllParameterSets

```
Get-GitHubOrganizationClusterDeploymentRecordsJob [-Org] <string> [-Cluster] <string>
 [-JobId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHOrganizationClusterDeploymentRecordsJob

## DESCRIPTION

The Get-GitHubOrganizationClusterDeploymentRecordsJob cmdlet invokes the GET method of the /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id} endpoint (Get cluster deployment records job status)

Get the status and results of a previously created cluster deployment records job.

Endpoint: GET /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -JobId 1
```

Invokes GET /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id}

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

### -Cluster

The cluster name.

Path parameter [ cluster ]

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

### -JobId

The ID of the job.

Path parameter [ job_id ]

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

OperationId: orgs/get-cluster-deployment-records-job
Category: orgs / artifact-metadata


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#get-cluster-deployment-records-job-status
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationClusterDeploymentRecordsJob.html)
- [https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#get-cluster-deployment-records-job-status
https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationClusterDeploymentRecordsJob.html]()
{% endraw %}
