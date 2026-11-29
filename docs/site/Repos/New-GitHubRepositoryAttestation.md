---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryAttestation.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryAttestation
---
{% raw %}

# New-GitHubRepositoryAttestation

## SYNOPSIS

Create an attestation

## SYNTAX

### Default (Default)

```
New-GitHubRepositoryAttestation [-Owner] <string> [-Repo] <string> -Bundle <Object>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubRepositoryAttestation [-Owner] <string> [-Repo] <string> -Body <Object> [-Bundle <Object>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryAttestation

## DESCRIPTION

The New-GitHubRepositoryAttestation cmdlet invokes the POST method of the /repos/{owner}/{repo}/attestations endpoint (Create an attestation)

Store an artifact attestation and associate it with a repository.

The authenticated user must have write permission to the repository and, if using a fine-grained access token, the 'attestations:write' permission is required.

Artifact attestations are meant to be created using the attest action (https://github.com/actions/attest).
For more information, see our guide on using artifact attestations to establish a build's provenance (https://docs.github.com/actions/security-guides/using-artifact-attestations-to-establish-provenance-for-builds).

Endpoint: POST /repos/{owner}/{repo}/attestations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubRepositoryAttestation -Owner 'octocat' -Repo 'Hello-World' -Bundle @{ key = 'value' } -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/attestations

### EXAMPLE 2

```powershell
New-GitHubRepositoryAttestation -Owner 'octocat' -Repo 'Hello-World' -Body @{ bundle = @{ key = 'value' } }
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

### -Bundle

The attestation's Sigstore Bundle.
Refer to the Sigstore Bundle Specification (https://github.com/sigstore/protobuf-specs/blob/main/protos/sigstore_bundle.proto) for more information.

Required unless -Body is used

```yaml
Type: System.Object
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

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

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

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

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

OperationId: repos/create-attestation
Category: repos / attestations


## RELATED LINKS

- [](https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#create-an-attestation
https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryAttestation.html)
- [https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#create-an-attestation
https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryAttestation.html]()
{% endraw %}
