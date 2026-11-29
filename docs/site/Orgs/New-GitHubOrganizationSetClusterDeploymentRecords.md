---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationSetClusterDeploymentRecords.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: New-GitHubOrganizationSetClusterDeploymentRecords
---
{% raw %}

# New-GitHubOrganizationSetClusterDeploymentRecords

## SYNOPSIS

Set cluster deployment records

## SYNTAX

### Default (Default)

```
New-GitHubOrganizationSetClusterDeploymentRecords [-Org] <string> [-Cluster] <string>
 -LogicalEnvironment <string> -Deployments <Object[]> [-PhysicalEnvironment <string>]
 [-PartialSuccess] [-ReturnRecords] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubOrganizationSetClusterDeploymentRecords [-Org] <string> [-Cluster] <string> -Body <Object>
 [-LogicalEnvironment <string>] [-Deployments <Object[]>] [-PhysicalEnvironment <string>]
 [-PartialSuccess] [-ReturnRecords] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewOrganizationSetClusterDeploymentRecords

## DESCRIPTION

The New-GitHubOrganizationSetClusterDeploymentRecords cmdlet invokes the POST method of the /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster} endpoint (Set cluster deployment records)

Set deployment records for a given cluster.
If proposed records in the 'deployments' field have identical 'cluster', 'logical_environment',
'physical_environment', and 'deployment_name' values as existing records, the existing records will be updated.
If no existing records match, new records will be created.
Note: Artifacts are uniquely identified by the combination of their repository and digest fields.
If two entries in the deployments
array resolve to the same repository and have identical digest fields but differing name and version fields, the endpoint will use
the artifact name and version from the record processed first, since a single artifact (identified by repository and digest) can
only have one name and version.

Endpoint: POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -LogicalEnvironment 'prod' -Deployments @(@{ key = 'value' }) -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}

### EXAMPLE 2

```powershell
' -Body @{ logical_environment = 'prod' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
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

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Deployments

The list of deployments to record.

Required unless -Body is used

```yaml
Type: System.Object[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LogicalEnvironment

The stage of the deployment.

Required unless -Body is used

Body property [ logical_environment ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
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

### -PartialSuccess

When enabled, deployments associated with repositories the actor can write to are processed
while deployments associated with repositories that cannot be resolved or written to by the actor
are skipped and reported in the 'errors' array.
When false (the default), the endpoint returns
an error if any targeted repository cannot be resolved, the actor lacks write access, or no matching attestation can be found.

Body property [ partial_success ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -PhysicalEnvironment

The physical region of the deployment.

Body property [ physical_environment ]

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

### -ReturnRecords

If true, the endpoint will return the set records in the response body

Body property [ return_records ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: orgs/set-cluster-deployment-records
Category: orgs / artifact-metadata


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#set-cluster-deployment-records
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationSetClusterDeploymentRecords.html)
- [https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#set-cluster-deployment-records
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationSetClusterDeploymentRecords.html]()
{% endraw %}
