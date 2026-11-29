---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryRepositoryAdvisory.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecurityAdvisories
PlatyPS schema version: 2024-05-01
title: New-GitHubSecurityAdvisoryRepositoryAdvisory
---
{% raw %}

# New-GitHubSecurityAdvisoryRepositoryAdvisory

## SYNOPSIS

Create a repository security advisory

## SYNTAX

### Default (Default)

```
New-GitHubSecurityAdvisoryRepositoryAdvisory [-Owner] <string> [-Repo] <string> -Summary <string>
 -Description <string> -Vulnerabilities <Object[]> [-CveId <string>] [-CweIds <string[]>]
 [-Credits <Object[]>] [-Severity <string>] [-CvssVectorString <string>] [-StartPrivateFork]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubSecurityAdvisoryRepositoryAdvisory [-Owner] <string> [-Repo] <string> -Body <Object>
 [-Summary <string>] [-Description <string>] [-Vulnerabilities <Object[]>] [-CveId <string>]
 [-CweIds <string[]>] [-Credits <Object[]>] [-Severity <string>] [-CvssVectorString <string>]
 [-StartPrivateFork] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewSecurityAdvisoryRepositoryAdvisory

## DESCRIPTION

The New-GitHubSecurityAdvisoryRepositoryAdvisory cmdlet invokes the POST method of the /repos/{owner}/{repo}/security-advisories endpoint (Create a repository security advisory)

Creates a new repository security advisory.

In order to create a draft repository security advisory, the authenticated user must be a security manager or administrator of that repository.

OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:write' scope to use this endpoint.

Endpoint: POST /repos/{owner}/{repo}/security-advisories
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubSecurityAdvisoryRepositoryAdvisory -Owner 'octocat' -Repo 'Hello-World' -Summary 'A new important advisory' -Description 'A more in-depth description of what the problem is.' -Vulnerabilities @(@{ key = 'value' }) -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/security-advisories

### EXAMPLE 2

```powershell
New-GitHubSecurityAdvisoryRepositoryAdvisory -Owner 'octocat' -Repo 'Hello-World' -Body @{ summary = 'A new important advisory' }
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

### -Credits

A list of users receiving credit for their participation in the security advisory.

```yaml
Type: System.Object[]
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

### -CveId

The Common Vulnerabilities and Exposures (CVE) ID.

Body property [ cve_id ]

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

### -CvssVectorString

The CVSS vector that calculates the severity of the advisory.
You must choose between setting this field or 'severity'.

Body property [ cvss_vector_string ]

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

### -CweIds

A list of Common Weakness Enumeration (CWE) IDs.

Body property [ cwe_ids ]

```yaml
Type: System.String[]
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

### -Description

A detailed description of what the advisory impacts.

Required unless -Body is used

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

### -Severity

The severity of the advisory.
You must choose between setting this field or 'cvss_vector_string'.

Allowed values:
'critical', 'high', 'medium', 'low'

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

### -StartPrivateFork

Whether to create a temporary private fork of the repository to collaborate on a fix.

Body property [ start_private_fork ]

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

### -Summary

A short summary of the advisory.

Required unless -Body is used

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

### -Vulnerabilities

A product affected by the vulnerability detailed in a repository security advisory.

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

OperationId: security-advisories/create-repository-advisory
Category: security-advisories / repository-advisories


## RELATED LINKS

- [](https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-repository-security-advisory
https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryRepositoryAdvisory.html)
- [https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-repository-security-advisory
https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryRepositoryAdvisory.html]()
{% endraw %}
