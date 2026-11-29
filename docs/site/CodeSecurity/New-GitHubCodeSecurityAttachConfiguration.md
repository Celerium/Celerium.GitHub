---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/New-GitHubCodeSecurityAttachConfiguration.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeSecurity
PlatyPS schema version: 2024-05-01
title: New-GitHubCodeSecurityAttachConfiguration
---
{% raw %}

# New-GitHubCodeSecurityAttachConfiguration

## SYNOPSIS

Attach a configuration to repositories

## SYNTAX

### Default (Default)

```
New-GitHubCodeSecurityAttachConfiguration [-Org] <string> [-ConfigurationId] <long> -Scope <string>
 [-SelectedRepositoryIds <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubCodeSecurityAttachConfiguration [-Org] <string> [-ConfigurationId] <long> -Body <Object>
 [-Scope <string>] [-SelectedRepositoryIds <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCodeSecurityAttachConfiguration

## DESCRIPTION

The New-GitHubCodeSecurityAttachConfiguration cmdlet invokes the POST method of the /orgs/{org}/code-security/configurations/{configuration_id}/attach endpoint (Attach a configuration to repositories)

Attach a code security configuration to a set of repositories.
If the repositories specified are already attached to a configuration, they will be re-attached to the provided configuration.

If insufficient GHAS licenses are available to attach the configuration to a repository, only free features will be enabled.

The authenticated user must be an administrator or security manager for the organization to use this endpoint.

Directly applying an enterprise-enforced configuration also requires permission to manage the enterprise's code security settings.
Without it, the request returns '403' and no repositories change.

When applying a different configuration, repositories with active enterprise-enforced attachments are skipped unless the authenticated user can manage the enterprise's code security settings; the remaining repositories are updated.
The request still returns '202' if every repository is skipped.

OAuth app tokens and classic PATs require the 'write:org' scope.
Directly applying an enterprise-enforced configuration also requires 'admin:enterprise' and is not supported by fine-grained PATs or GitHub App access tokens.

Endpoint: POST /orgs/{org}/code-security/configurations/{configuration_id}/attach
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCodeSecurityAttachConfiguration -Org 'github' -ConfigurationId 1 -Scope 'all' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/code-security/configurations/{configuration_id}/attach

### EXAMPLE 2

```powershell
New-GitHubCodeSecurityAttachConfiguration -Org 'github' -ConfigurationId 1 -Body @{ scope = 'all' }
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

### -ConfigurationId

The unique identifier of the code security configuration.

Path parameter [ configuration_id ]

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

### -Scope

The type of repositories to attach the configuration to.
'selected' means the configuration will be attached to only the repositories specified by 'selected_repository_ids'

Required unless -Body is used

Allowed values:
'all', 'all_without_configurations', 'public', 'private_or_internal', 'selected'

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

### -SelectedRepositoryIds

An array of repository IDs to attach the configuration to.
You can only provide a list of repository ids when the 'scope' is set to 'selected'.

Body property [ selected_repository_ids ]

```yaml
Type: System.Int64[]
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: code-security/attach-configuration
Category: code-security / configurations


## RELATED LINKS

- [](https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#attach-a-configuration-to-repositories
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/New-GitHubCodeSecurityAttachConfiguration.html)
- [https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#attach-a-configuration-to-repositories
https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/New-GitHubCodeSecurityAttachConfiguration.html]()
{% endraw %}
