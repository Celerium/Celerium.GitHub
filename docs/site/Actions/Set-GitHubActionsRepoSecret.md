---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsRepoSecret.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Set-GitHubActionsRepoSecret
---
{% raw %}

# Set-GitHubActionsRepoSecret

## SYNOPSIS

Create or update a repository secret

## SYNTAX

### Default (Default)

```
Set-GitHubActionsRepoSecret [-Owner] <string> [-Repo] <string> [-SecretName] <string>
 -EncryptedValue <string> -KeyId <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubActionsRepoSecret [-Owner] <string> [-Repo] <string> [-SecretName] <string> -Body <Object>
 [-EncryptedValue <string>] [-KeyId <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActionsRepoSecret

## DESCRIPTION

The Set-GitHubActionsRepoSecret cmdlet invokes the PUT method of the /repos/{owner}/{repo}/actions/secrets/{secret_name} endpoint (Create or update a repository secret)

Creates or updates a repository secret with an encrypted value.
Encrypt your secret using
LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages).
For more information, see "Encrypting secrets for the REST API (https://docs.github.com/rest/guides/encrypting-secrets-for-the-rest-api)."

Authenticated users must have collaborator access to a repository to create, update, or read secrets.

OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: PUT /repos/{owner}/{repo}/actions/secrets/{secret_name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -EncryptedValue 'c2VjcmV0' -KeyId '012345678912345678' -Body @{ key = 'value' }
```

Invokes PUT /repos/{owner}/{repo}/actions/secrets/{secret_name}

### EXAMPLE 2

```powershell
' -Body @{ encrypted_value = 'c2VjcmV0' }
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

Value for your secret, encrypted with LibSodium (https://libsodium.gitbook.io/doc/bindings_for_other_languages) using the public key retrieved from the Get a repository public key (https://docs.github.com/rest/actions/secrets#get-a-repository-public-key) endpoint.

Required unless -Body is used

Body property [ encrypted_value ]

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

### -KeyId

ID of the key you used to encrypt the secret.

Required unless -Body is used

Body property [ key_id ]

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
  Position: 2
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

OperationId: actions/create-or-update-repo-secret
Category: actions / secrets


## RELATED LINKS

- [](https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsRepoSecret.html)
- [https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsRepoSecret.html]()
{% endraw %}
