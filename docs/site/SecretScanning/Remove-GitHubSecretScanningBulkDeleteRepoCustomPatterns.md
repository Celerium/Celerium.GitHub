---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: SecretScanning
PlatyPS schema version: 2024-05-01
title: Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns
---
{% raw %}

# Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns

## SYNOPSIS

Bulk delete repository custom patterns

## SYNTAX

### Default (Default)

```
Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns [-Owner] <string> [-Repo] <string>
 -Patterns <Object[]> [-PostDeleteAction <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns [-Owner] <string> [-Repo] <string>
 -Body <Object> [-Patterns <Object[]>] [-PostDeleteAction <string>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveSecretScanningBulkDeleteRepoCustomPatterns

## DESCRIPTION

The Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/secret-scanning/custom-patterns endpoint (Bulk delete repository custom patterns)

Bulk deletes secret scanning custom patterns for a repository.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.
If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

Fine-grained access tokens require the 'administration:write' repository permission.

Endpoint: DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns -Owner 'octocat' -Repo 'Hello-World' -Patterns @(@{ key = 'value' }) -Body @{ key = 'value' }
```

Invokes DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns

### EXAMPLE 2

```powershell
Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns -Owner 'octocat' -Repo 'Hello-World' -Body @{ patterns = @(@{ key = 'value' }) }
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

### -Patterns

The list of custom patterns to delete.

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

### -PostDeleteAction

What to do with alerts associated with the deleted patterns.
'delete_alerts' permanently removes the alerts.
'resolve_alerts' resolves the alerts as "pattern deleted".
Defaults to 'delete_alerts' when not specified.

Body property [ post_delete_action ]

Default value: delete_alerts

Allowed values:
'delete_alerts', 'resolve_alerts'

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

OperationId: secret-scanning/bulk-delete-repo-custom-patterns
Category: secret-scanning / custom-patterns


## RELATED LINKS

- [](https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-delete-repository-custom-patterns
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns.html)
- [https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-delete-repository-custom-patterns
https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns.html]()
{% endraw %}
