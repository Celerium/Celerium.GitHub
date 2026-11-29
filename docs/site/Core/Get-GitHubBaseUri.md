---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Core/Get-GitHubBaseUri.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Core
PlatyPS schema version: 2024-05-01
title: Get-GitHubBaseUri
---
{% raw %}

# Get-GitHubBaseUri

## SYNOPSIS

Gets the base uri of the GitHub API

## SYNTAX

### __AllParameterSets

```
Get-GitHubBaseUri [-UploadUri]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHBaseUri

## DESCRIPTION

The Get-GitHubBaseUri function returns the base uri that requests are sent to
(default https://api.github.com), or the upload uri with -UploadUri

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubBaseUri
```

Returns https://api.github.com unless it was changed

### EXAMPLE 2

```powershell
Get-GitHubBaseUri -UploadUri
```

Returns https://uploads.github.com unless it was changed

## PARAMETERS

### -UploadUri

Return the upload uri instead of the base uri

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Aliases: Get-GHBaseUri


## RELATED LINKS

- [](https://celerium.github.io/Celerium.GitHub/site/Core/Get-GitHubBaseUri.html)
{% endraw %}
