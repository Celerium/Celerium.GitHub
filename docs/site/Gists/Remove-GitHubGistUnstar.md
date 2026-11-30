---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Gists/Remove-GitHubGistUnstar.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Gists
PlatyPS schema version: 2024-05-01
title: Remove-GitHubGistUnstar
---
{% raw %}

# Remove-GitHubGistUnstar

## SYNOPSIS

Unstar a gist

## SYNTAX

### __AllParameterSets

```
Remove-GitHubGistUnstar [-GistId] <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveGistUnstar

## DESCRIPTION

The Remove-GitHubGistUnstar cmdlet invokes the DELETE method of the /gists/{gist_id}/star endpoint (Unstar a gist)

Endpoint: DELETE /gists/{gist_id}/star
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes DELETE /gists/{gist_id}/star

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

### -GistId

The unique identifier of the gist.

Path parameter [ gist_id ]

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

OperationId: gists/unstar
Category: gists / gists
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#unstar-a-gist
https://celerium.github.io/Celerium.GitHub/site/Gists/Remove-GitHubGistUnstar.html)
- [https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#unstar-a-gist
https://celerium.github.io/Celerium.GitHub/site/Gists/Remove-GitHubGistUnstar.html]()
{% endraw %}
