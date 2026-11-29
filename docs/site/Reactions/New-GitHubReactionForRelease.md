---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Reactions/New-GitHubReactionForRelease.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Reactions
PlatyPS schema version: 2024-05-01
title: New-GitHubReactionForRelease
---
{% raw %}

# New-GitHubReactionForRelease

## SYNOPSIS

Create reaction for a release

## SYNTAX

### Default (Default)

```
New-GitHubReactionForRelease [-Owner] <string> [-Repo] <string> [-ReleaseId] <long>
 -Content <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubReactionForRelease [-Owner] <string> [-Repo] <string> [-ReleaseId] <long> -Body <Object>
 [-Content <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewReactionForRelease

## DESCRIPTION

The New-GitHubReactionForRelease cmdlet invokes the POST method of the /repos/{owner}/{repo}/releases/{release_id}/reactions endpoint (Create reaction for a release)

Create a reaction to a release (https://docs.github.com/rest/releases/releases#get-a-release).
A response with a 'Status: 200 OK' means that you already added the reaction type to this release.

Endpoint: POST /repos/{owner}/{repo}/releases/{release_id}/reactions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubReactionForRelease -Owner 'octocat' -Repo 'Hello-World' -ReleaseId 1 -Content '+1' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/releases/{release_id}/reactions

### EXAMPLE 2

```powershell
New-GitHubReactionForRelease -Owner 'octocat' -Repo 'Hello-World' -ReleaseId 1 -Body @{ content = '+1' }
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

### -Content

The reaction type (https://docs.github.com/rest/reactions/reactions#about-reactions) to add to the release.

Required unless -Body is used

Allowed values:
'+1', 'laugh', 'heart', 'hooray', 'rocket', 'eyes'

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

### -ReleaseId

The unique identifier of the release.

Path parameter [ release_id ]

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

OperationId: reactions/create-for-release
Category: reactions / reactions


## RELATED LINKS

- [](https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-release
https://celerium.github.io/Celerium.GitHub/site/Reactions/New-GitHubReactionForRelease.html)
- [https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-release
https://celerium.github.io/Celerium.GitHub/site/Reactions/New-GitHubReactionForRelease.html]()
{% endraw %}
