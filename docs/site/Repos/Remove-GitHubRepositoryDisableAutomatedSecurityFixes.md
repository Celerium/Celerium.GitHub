---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Remove-GitHubRepositoryDisableAutomatedSecurityFixes.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Remove-GitHubRepositoryDisableAutomatedSecurityFixes
---
{% raw %}

# Remove-GitHubRepositoryDisableAutomatedSecurityFixes

## SYNOPSIS

Disable Dependabot security updates

## SYNTAX

### __AllParameterSets

```
Remove-GitHubRepositoryDisableAutomatedSecurityFixes [-Owner] <string> [-Repo] <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveRepositoryDisableAutomatedSecurityFixes

## DESCRIPTION

The Remove-GitHubRepositoryDisableAutomatedSecurityFixes cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/automated-security-fixes endpoint (Disable Dependabot security updates)

Disables Dependabot security updates for a repository.
The authenticated user must have admin access to the repository.
For more information, see "Configuring Dependabot security updates (https://docs.github.com/articles/configuring-automated-security-fixes)".

Endpoint: DELETE /repos/{owner}/{repo}/automated-security-fixes
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubRepositoryDisableAutomatedSecurityFixes -Owner 'octocat' -Repo 'Hello-World'
```

Invokes DELETE /repos/{owner}/{repo}/automated-security-fixes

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

OperationId: repos/disable-automated-security-fixes
Category: repos / repos


## RELATED LINKS

- [](https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-dependabot-security-updates
https://celerium.github.io/Celerium.GitHub/site/Repos/Remove-GitHubRepositoryDisableAutomatedSecurityFixes.html)
- [https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-dependabot-security-updates
https://celerium.github.io/Celerium.GitHub/site/Repos/Remove-GitHubRepositoryDisableAutomatedSecurityFixes.html]()
{% endraw %}
