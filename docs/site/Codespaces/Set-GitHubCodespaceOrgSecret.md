---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceOrgSecret.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Codespaces
PlatyPS schema version: 2024-05-01
title: Set-GitHubCodespaceOrgSecret
---
{% raw %}

# Set-GitHubCodespaceOrgSecret

## SYNOPSIS

Create or update an organization secret

## SYNTAX

### Default (Default)

```
Set-GitHubCodespaceOrgSecret [-Org] <string> [-SecretName] <string> -Visibility <string>
 [-EncryptedValue <string>] [-KeyId <string>] [-SelectedRepositoryIds <long[]>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCodespaceOrgSecret [-Org] <string> [-SecretName] <string> -Body <Object>
 [-Visibility <string>] [-EncryptedValue <string>] [-KeyId <string>]
 [-SelectedRepositoryIds <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCodespaceOrgSecret

## DESCRIPTION

The Set-GitHubCodespaceOrgSecret cmdlet invokes the PUT method of the /orgs/{org}/codespaces/secrets/{secret_name} endpoint (Create or update an organization secret)

Creates or updates an organization development environment secret with an encrypted value.
Encrypt your secret using
LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages).
For more information, see "Encrypting secrets for the REST API (https://docs.github.com/rest/guides/encrypting-secrets-for-the-rest-api)."

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: PUT /orgs/{org}/codespaces/secrets/{secret_name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Visibility 'all' -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/codespaces/secrets/{secret_name}

### EXAMPLE 2

```powershell
' -Body @{ visibility = 'all' }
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

### -EncryptedValue

The value for your secret, encrypted with LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages) using the public key retrieved from the Get an organization public key (https://docs.github.com/rest/codespaces/organization-secrets#get-an-organization-public-key) endpoint.

Body property [ encrypted_value ]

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

### -KeyId

The ID of the key you used to encrypt the secret.

Body property [ key_id ]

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

An array of repository IDs that can access the organization secret.
You can only provide a list of repository IDs when the 'visibility' is set to 'selected'.
You can manage the list of selected repositories using the List selected repositories for an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#list-selected-repositories-for-an-organization-secret), Set selected repositories for an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#set-selected-repositories-for-an-organization-secret), and Remove selected repository from an organization secret (https://docs.github.com/rest/codespaces/organization-secrets#remove-selected-repository-from-an-organization-secret) endpoints.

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

### -Visibility

Which type of organization repositories have access to the organization secret.
'selected' means only the repositories specified by 'selected_repository_ids' can access the secret.

Required unless -Body is used

Allowed values:
'all', 'private', 'selected'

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

OperationId: codespaces/create-or-update-org-secret
Category: codespaces / organization-secrets
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceOrgSecret.html)
- [https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret
https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceOrgSecret.html]()
{% endraw %}
