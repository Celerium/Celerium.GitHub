---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Pages/Set-GitHubRepositoryInformationAboutPagesSite.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Pages
PlatyPS schema version: 2024-05-01
title: Set-GitHubRepositoryInformationAboutPagesSite
---
{% raw %}

# Set-GitHubRepositoryInformationAboutPagesSite

## SYNOPSIS

Update information about a GitHub Pages site

## SYNTAX

### __AllParameterSets

```
Set-GitHubRepositoryInformationAboutPagesSite [-Owner] <string> [-Repo] <string> [-Cname <string>]
 [-HttpsEnforced] [-BuildType <string>] [-Source <Object>] [-Body <Object>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetRepositoryInformationAboutPagesSite

## DESCRIPTION

The Set-GitHubRepositoryInformationAboutPagesSite cmdlet invokes the PUT method of the /repos/{owner}/{repo}/pages endpoint (Update information about a GitHub Pages site)

Updates information for a GitHub Pages site.
For more information, see "About GitHub Pages (/github/working-with-github-pages/about-github-pages).

The authenticated user must be a repository administrator, maintainer, or have the 'manage GitHub Pages settings' permission.

OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: PUT /repos/{owner}/{repo}/pages
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubRepositoryInformationAboutPagesSite -Owner 'octocat' -Repo 'Hello-World'
```

Invokes PUT /repos/{owner}/{repo}/pages

### EXAMPLE 2

```powershell
Set-GitHubRepositoryInformationAboutPagesSite -Owner 'octocat' -Repo 'Hello-World' -Body @{ cname = 'octocatblog.com' }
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

### -BuildType

The process by which the GitHub Pages site will be built.
'workflow' means that the site is built by a custom GitHub Actions workflow.
'legacy' means that the site is built by GitHub when changes are pushed to a specific branch.

Body property [ build_type ]

Allowed values:
'legacy', 'workflow'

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

### -Cname

Specify a custom domain for the repository.
Sending a 'null' value will remove the custom domain.
For more about custom domains, see "Using a custom domain with GitHub Pages (https://docs.github.com/pages/configuring-a-custom-domain-for-your-github-pages-site)."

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

### -HttpsEnforced

Specify whether HTTPS should be enforced for the repository.

Body property [ https_enforced ]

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

### -Source

Update the source for the repository.
Must include the branch name, and may optionally specify the subdirectory '/docs'.
Possible values are '"gh-pages"', '"master"', and '"master /docs"'.

```yaml
Type: System.Object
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

OperationId: repos/update-information-about-pages-site
Category: pages / pages


## RELATED LINKS

- [](https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#update-information-about-a-apiname-pages-site
https://celerium.github.io/Celerium.GitHub/site/Pages/Set-GitHubRepositoryInformationAboutPagesSite.html)
- [https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#update-information-about-a-apiname-pages-site
https://celerium.github.io/Celerium.GitHub/site/Pages/Set-GitHubRepositoryInformationAboutPagesSite.html]()
{% endraw %}
