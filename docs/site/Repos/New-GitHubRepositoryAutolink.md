---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryAutolink.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: New-GitHubRepositoryAutolink
---
{% raw %}

# New-GitHubRepositoryAutolink

## SYNOPSIS

Create an autolink reference for a repository

## SYNTAX

### Default (Default)

```
New-GitHubRepositoryAutolink [-Owner] <string> [-Repo] <string> -KeyPrefix <string>
 -UrlTemplate <string> [-IsAlphanumeric] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubRepositoryAutolink [-Owner] <string> [-Repo] <string> -Body <Object> [-KeyPrefix <string>]
 [-UrlTemplate <string>] [-IsAlphanumeric] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewRepositoryAutolink

## DESCRIPTION

The New-GitHubRepositoryAutolink cmdlet invokes the POST method of the /repos/{owner}/{repo}/autolinks endpoint (Create an autolink reference for a repository)

Users with admin access to the repository can create an autolink.

Endpoint: POST /repos/{owner}/{repo}/autolinks
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/autolinks

### EXAMPLE 2

```powershell
New-GitHubRepositoryAutolink -Owner 'octocat' -Repo 'Hello-World' -Body @{ key_prefix = 'TICKET-' }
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

### -IsAlphanumeric

Whether this autolink reference matches alphanumeric characters.
If true, the '<num>' parameter of the 'url_template' matches alphanumeric characters 'A-Z' (case insensitive), '0-9', and '-'.
If false, this autolink reference only matches numeric characters.

Body property [ is_alphanumeric ]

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

### -KeyPrefix

This prefix appended by certain characters will generate a link any time it is found in an issue, pull request, or commit.

Required unless -Body is used

Body property [ key_prefix ]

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

### -UrlTemplate

The URL must contain '<num>' for the reference number.
'<num>' matches different characters depending on the value of 'is_alphanumeric'.

Required unless -Body is used

Body property [ url_template ]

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

OperationId: repos/create-autolink
Category: repos / autolinks


## RELATED LINKS

- [](https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#create-an-autolink-reference-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryAutolink.html)
- [https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#create-an-autolink-reference-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Repos/New-GitHubRepositoryAutolink.html]()
{% endraw %}
