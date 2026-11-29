---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueArtifact.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Issues
PlatyPS schema version: 2024-05-01
title: New-GitHubIssueArtifact
---
{% raw %}

# New-GitHubIssueArtifact

## SYNOPSIS

Create an issue artifact

## SYNTAX

### Default (Default)

```
New-GitHubIssueArtifact [-Owner] <string> [-Repo] <string> [-IssueNumber] <long> -Name <string>
 -BodyText <string> [-Type <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubIssueArtifact [-Owner] <string> [-Repo] <string> [-IssueNumber] <long> -Body <Object>
 [-Name <string>] [-BodyText <string>] [-Type <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewIssueArtifact

## DESCRIPTION

The New-GitHubIssueArtifact cmdlet invokes the POST method of the /repos/{owner}/{repo}/issues/{issue_number}/artifacts endpoint (Create an issue artifact)

Creates an artifact attached to an issue.

The artifact type defaults to 'generic' when omitted.
Creating an artifact
requires permission to update the issue.

The request can return '403' if the repository is read-only or locked, or a
GitHub App installation has only 'issues: read' permission.

To create an HTML artifact, set 'type' to 'embedded_html' and provide the HTML source
in 'body'.
Open the returned 'html_url' to inspect the source, then select
Preview to view the rendered artifact.
Select Show source to return
to the HTML source.

Endpoint: POST /repos/{owner}/{repo}/issues/{issue_number}/artifacts
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/issues/{issue_number}/artifacts

### EXAMPLE 2

```powershell
New-GitHubIssueArtifact -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ name = 'Research notes' }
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

### -BodyText

The artifact content.
For 'embedded_html' artifacts, provide the HTML source.

Required unless -Body is used

Body property [ body ]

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

### -IssueNumber

The number that identifies the issue.

Path parameter [ issue_number ]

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

### -Name

The human-readable name of the artifact.

Required unless -Body is used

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

### -Type

The artifact type.

Default value: generic

Allowed values:
'generic', 'link', 'plan', 'embedded_html'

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: issues/create-issue-artifact
Category: issues / artifacts


## RELATED LINKS

- [](https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#create-an-issue-artifact
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueArtifact.html)
- [https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#create-an-issue-artifact
https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueArtifact.html]()
{% endraw %}
