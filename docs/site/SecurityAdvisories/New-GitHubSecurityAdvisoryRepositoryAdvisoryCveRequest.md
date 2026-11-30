---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecurityAdvisories
PlatyPS schema version: 2024-05-01
title: New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest
---
{% raw %}

# New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest

## SYNOPSIS

Request a CVE for a repository security advisory

## SYNTAX

### __AllParameterSets

```
New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest [-Owner] <string> [-Repo] <string>
 [-GhsaId] <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewSecurityAdvisoryRepositoryAdvisoryCveRequest

## DESCRIPTION

The New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest cmdlet invokes the POST method of the /repos/{owner}/{repo}/security-advisories/{ghsa_id}/cve endpoint (Request a CVE for a repository security advisory)

If you want a CVE identification number for the security vulnerability in your project, and don't already have one, you can request a CVE identification number from GitHub.
For more information see "Requesting a CVE identification number (https://docs.github.com/code-security/security-advisories/repository-security-advisories/publishing-a-repository-security-advisory#requesting-a-cve-identification-number-optional)."

You may request a CVE for public repositories, but cannot do so for private repositories.

In order to request a CVE for a repository security advisory, the authenticated user must be a security manager or administrator of that repository.

OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:write' scope to use this endpoint.

Endpoint: POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/cve
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/cve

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
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

OperationId: security-advisories/create-repository-advisory-cve-request
Category: security-advisories / repository-advisories


## RELATED LINKS

- [](https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#request-a-cve-for-a-repository-security-advisory
https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest.html)
- [https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#request-a-cve-for-a-repository-security-advisory
https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest.html]()
{% endraw %}
