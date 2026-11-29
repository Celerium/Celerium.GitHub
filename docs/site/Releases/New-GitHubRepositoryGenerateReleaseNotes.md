---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Releases/New-GitHubRepositoryGenerateReleaseNotes.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Releases
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryGenerateReleaseNotes
---
{% raw %}

# New-GitHubRepositoryGenerateReleaseNotes

## SYNOPSIS

Generate release notes content for a release

## SYNTAX

### Default (Default)

```
New-GitHubRepositoryGenerateReleaseNotes [-Owner] <string> [-Repo] <string> -TagName <string>
 [-TargetCommitish <string>] [-PreviousTagName <string>] [-ConfigurationFilePath <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubRepositoryGenerateReleaseNotes [-Owner] <string> [-Repo] <string> -Body <Object>
 [-TagName <string>] [-TargetCommitish <string>] [-PreviousTagName <string>]
 [-ConfigurationFilePath <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryGenerateReleaseNotes

## DESCRIPTION

The New-GitHubRepositoryGenerateReleaseNotes cmdlet invokes the POST method of the /repos/{owner}/{repo}/releases/generate-notes endpoint (Generate release notes content for a release)

Generate a name and body describing a release (https://docs.github.com/rest/releases/releases#get-a-release).
The body content will be markdown formatted and contain information like the changes since last release and users who contributed.
The generated release notes are not saved anywhere.
They are intended to be generated and used when creating a new release.

Endpoint: POST /repos/{owner}/{repo}/releases/generate-notes
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubRepositoryGenerateReleaseNotes -Owner 'octocat' -Repo 'Hello-World' -TagName 'v1.0.0' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/releases/generate-notes

### EXAMPLE 2

```powershell
New-GitHubRepositoryGenerateReleaseNotes -Owner 'octocat' -Repo 'Hello-World' -Body @{ tag_name = 'v1.0.0' }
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

### -ConfigurationFilePath

Specifies a path to a file in the repository containing configuration settings used for generating the release notes.
If unspecified, the configuration file located in the repository at '.github/release.yml' or '.github/release.yaml' will be used.
If that is not present, the default configuration will be used.

Body property [ configuration_file_path ]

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

### -PreviousTagName

The name of the previous tag to use as the starting point for the release notes.
Use to manually specify the range for the set of changes considered as part this release.

Body property [ previous_tag_name ]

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

### -TagName

The tag name for the release.
This can be an existing tag or a new one.

Required unless -Body is used

Body property [ tag_name ]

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

### -TargetCommitish

Specifies the commitish value that will be the target for the release's tag.
Required if the supplied tag_name does not reference an existing tag.
Ignored if the tag_name already exists.

Body property [ target_commitish ]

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

OperationId: repos/generate-release-notes
Category: releases / releases


## RELATED LINKS

- [](https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#generate-release-notes-content-for-a-release
https://celerium.github.io/Celerium.GitHub/site/Releases/New-GitHubRepositoryGenerateReleaseNotes.html)
- [https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#generate-release-notes-content-for-a-release
https://celerium.github.io/Celerium.GitHub/site/Releases/New-GitHubRepositoryGenerateReleaseNotes.html]()
{% endraw %}
