---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceSelectedReposForOrgSecret.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Set-GitHubCodespaceSelectedReposForOrgSecret
---
{% raw %}

# Set-GitHubCodespaceSelectedReposForOrgSecret

## SYNOPSIS

Set selected repositories for an organization secret

## SYNTAX

### Default (Default)

```
Set-GitHubCodespaceSelectedReposForOrgSecret [-Org] <string> [-SecretName] <string>
 -SelectedRepositoryIds <long[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCodespaceSelectedReposForOrgSecret [-Org] <string> [-SecretName] <string> -Body <Object>
 [-SelectedRepositoryIds <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCodespaceSelectedReposForOrgSecret

## DESCRIPTION

The Set-GitHubCodespaceSelectedReposForOrgSecret cmdlet invokes the PUT method of the /orgs/{org}/codespaces/secrets/{secret_name}/repositories endpoint (Set selected repositories for an organization secret)

Replaces all repositories for an organization development environment secret when the 'visibility'
for repository access is set to 'selected'.
The visibility is set when you Create
or update an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#create-or-update-an-organization-secret).

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories

### EXAMPLE 2

```powershell
' -Body @{ selected_repository_ids = 1, 2 }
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

### -SecretName

The name of the secret.

Path parameter [ secret_name ]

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

### -SelectedRepositoryIds

An array of repository ids that can access the organization secret.
You can only provide a list of repository ids when the 'visibility' is set to 'selected'.
You can add and remove individual repositories using the Set selected repositories for an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#set-selected-repositories-for-an-organization-secret) and Remove selected repository from an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#remove-selected-repository-from-an-organization-secret) endpoints.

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

OperationId: codespaces/set-selected-repos-for-org-secret
Category: codespaces / organization-secrets
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceSelectedReposForOrgSecret.html)
- [https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceSelectedReposForOrgSecret.html]()
{% endraw %}
