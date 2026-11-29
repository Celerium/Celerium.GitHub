---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Remove-GitHubCodeScanningCodeqlDatabase.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeScanning
PlatyPS schema version: 2024-05-01
title: Remove-GitHubCodeScanningCodeqlDatabase
---
{% raw %}

# Remove-GitHubCodeScanningCodeqlDatabase

## SYNOPSIS

Delete a CodeQL database

## SYNTAX

### __AllParameterSets

```
Remove-GitHubCodeScanningCodeqlDatabase [-Owner] <string> [-Repo] <string> [-Language] <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveCodeScanningCodeqlDatabase

## DESCRIPTION

The Remove-GitHubCodeScanningCodeqlDatabase cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/code-scanning/codeql/databases/{language} endpoint (Delete a CodeQL database)

Deletes a CodeQL database for a language in a repository.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

Endpoint: DELETE /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes DELETE /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}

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

### -Language

The language of the CodeQL database.

Path parameter [ language ]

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

OperationId: code-scanning/delete-codeql-database
Category: code-scanning / code-scanning


## RELATED LINKS

- [](https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#delete-a-codeql-database
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Remove-GitHubCodeScanningCodeqlDatabase.html)
- [https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#delete-a-codeql-database
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Remove-GitHubCodeScanningCodeqlDatabase.html]()
{% endraw %}
