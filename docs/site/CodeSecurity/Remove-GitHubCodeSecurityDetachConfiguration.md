---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Remove-GitHubCodeSecurityDetachConfiguration.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeSecurity
PlatyPS schema version: 2024-05-01
title: Remove-GitHubCodeSecurityDetachConfiguration
---
{% raw %}

# Remove-GitHubCodeSecurityDetachConfiguration

## SYNOPSIS

Detach configurations from repositories

## SYNTAX

### Default (Default)

```
Remove-GitHubCodeSecurityDetachConfiguration [-Org] <string> -SelectedRepositoryIds <long[]>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Remove-GitHubCodeSecurityDetachConfiguration [-Org] <string> -Body <Object>
 [-SelectedRepositoryIds <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveCodeSecurityDetachConfiguration

## DESCRIPTION

The Remove-GitHubCodeSecurityDetachConfiguration cmdlet invokes the DELETE method of the /orgs/{org}/code-security/configurations/detach endpoint (Detach configurations from repositories)

Detach code security configuration(s) from a set of repositories.
Repositories will retain their settings but will no longer be associated with the configuration.

The authenticated user must be an administrator or security manager for the organization to use this endpoint.

Repositories with active enterprise-enforced attachments are skipped unless the authenticated user can manage the enterprise's code security settings; the rest are detached.
Inactive enterprise-enforced attachments, such as failed attachments, are detached.
The request still returns '204' if every repository is skipped.

OAuth app tokens and classic PATs require the 'write:org' scope.
Managing enterprise-enforced configurations also requires 'admin:enterprise' and is not supported by fine-grained PATs or GitHub App access tokens.

Endpoint: DELETE /orgs/{org}/code-security/configurations/detach
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubCodeSecurityDetachConfiguration -Org 'github' -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }
```

Invokes DELETE /orgs/{org}/code-security/configurations/detach

### EXAMPLE 2

```powershell
Remove-GitHubCodeSecurityDetachConfiguration -Org 'github' -Body @{ selected_repository_ids = 1, 2 }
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

### -SelectedRepositoryIds

An array of repository IDs to detach from configurations.
Up to 250 IDs can be provided.

Required unless -Body is used

Body property [ selected_repository_ids ]

```yaml
Type: System.Int64[]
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

OperationId: code-security/detach-configuration
Category: code-security / configurations


## RELATED LINKS

- [](https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#detach-configurations-from-repositories
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Remove-GitHubCodeSecurityDetachConfiguration.html)
- [https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#detach-configurations-from-repositories
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Remove-GitHubCodeSecurityDetachConfiguration.html]()
{% endraw %}
