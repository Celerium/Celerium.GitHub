---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pages/Remove-GitHubRepositoryPagesSite.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pages
PlatyPS schema version: 2024-05-01
title: Remove-GitHubRepositoryPagesSite
---
{% raw %}

# Remove-GitHubRepositoryPagesSite

## SYNOPSIS

Delete a GitHub Pages site

## SYNTAX

### __AllParameterSets

```
Remove-GitHubRepositoryPagesSite [-Owner] <string> [-Repo] <string> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveRepositoryPagesSite

## DESCRIPTION

The Remove-GitHubRepositoryPagesSite cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/pages endpoint (Delete a GitHub Pages site)

Deletes a GitHub Pages site.
For more information, see "About GitHub Pages (/github/working-with-github-pages/about-github-pages).

The authenticated user must be a repository administrator, maintainer, or have the 'manage GitHub Pages settings' permission.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: DELETE /repos/{owner}/{repo}/pages
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubRepositoryPagesSite -Owner 'octocat' -Repo 'Hello-World'
```

Invokes DELETE /repos/{owner}/{repo}/pages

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

OperationId: repos/delete-pages-site
Category: pages / pages


## RELATED LINKS

- [](https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#delete-a-apiname-pages-site
https://celerium.github.io/Celerium.GitHub/site/Pages/Remove-GitHubRepositoryPagesSite.html)
- [https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#delete-a-apiname-pages-site
https://celerium.github.io/Celerium.GitHub/site/Pages/Remove-GitHubRepositoryPagesSite.html]()
{% endraw %}
