---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsCacheById.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Remove-GitHubActionsCacheById
---
{% raw %}

# Remove-GitHubActionsCacheById

## SYNOPSIS

Delete a GitHub Actions cache for a repository (using a cache ID)

## SYNTAX

### __AllParameterSets

```
Remove-GitHubActionsCacheById [-Owner] <string> [-Repo] <string> [-CacheId] <long>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveActionsCacheById

## DESCRIPTION

The Remove-GitHubActionsCacheById cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/actions/caches/{cache_id} endpoint (Delete a GitHub Actions cache for a repository (using a cache ID))

Deletes a GitHub Actions cache for a repository, using a cache ID.

OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: DELETE /repos/{owner}/{repo}/actions/caches/{cache_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubActionsCacheById -Owner 'octocat' -Repo 'Hello-World' -CacheId 1
```

Invokes DELETE /repos/{owner}/{repo}/actions/caches/{cache_id}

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

### -CacheId

The unique identifier of the GitHub Actions cache.

Path parameter [ cache_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: actions/delete-actions-cache-by-id
Category: actions / cache


## RELATED LINKS

- [](https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#delete-a-github-actions-cache-for-a-repository-using-a-cache-id
https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsCacheById.html)
- [https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#delete-a-github-actions-cache-for-a-repository-using-a-cache-id
https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsCacheById.html]()
{% endraw %}
