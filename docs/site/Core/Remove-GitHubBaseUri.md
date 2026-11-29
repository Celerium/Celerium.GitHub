---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Core/Remove-GitHubBaseUri.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Core
PlatyPS schema version: 2024-05-01
title: Remove-GitHubBaseUri
---
{% raw %}

# Remove-GitHubBaseUri

## SYNOPSIS

Resets the base uri of the GitHub API to the default

## SYNTAX

### __AllParameterSets

```
Remove-GitHubBaseUri [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveBaseUri

## DESCRIPTION

The Remove-GitHubBaseUri function resets the base uri to https://api.github.com & the upload uri to
https://uploads.github.com

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubBaseUri
```

Resets both uris to the defaults

## PARAMETERS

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

## OUTPUTS

## NOTES

Aliases: Get-GHRemoveBaseUri


## RELATED LINKS

- [](https://celerium.github.io/Celerium.GitHub/site/Core/Remove-GitHubBaseUri.html)
{% endraw %}
