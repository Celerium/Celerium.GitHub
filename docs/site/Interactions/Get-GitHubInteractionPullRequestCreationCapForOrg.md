---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestCreationCapForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Interactions
PlatyPS schema version: 2024-05-01
title: Get-GitHubInteractionPullRequestCreationCapForOrg
---
{% raw %}

# Get-GitHubInteractionPullRequestCreationCapForOrg

## SYNOPSIS

Get pull request creation cap for an org

## SYNTAX

### __AllParameterSets

```
Get-GitHubInteractionPullRequestCreationCapForOrg [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHInteractionPullRequestCreationCapForOrg

## DESCRIPTION

The Get-GitHubInteractionPullRequestCreationCapForOrg cmdlet invokes the GET method of the /orgs/{org}/interaction-limits/pulls/creation-cap endpoint (Get pull request creation cap for an org)

Gets the pull request creation cap configuration for an organization.
The cap limits the total number of open pull requests a user can have across all public
repositories in the organization at one time.

Only users with admin access to the organization can view the cap configuration.

Endpoint: GET /orgs/{org}/interaction-limits/pulls/creation-cap
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubInteractionPullRequestCreationCapForOrg -Org 'github'
```

Invokes GET /orgs/{org}/interaction-limits/pulls/creation-cap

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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

OperationId: interactions/get-pull-request-creation-cap-for-org
Category: interactions / orgs


## RELATED LINKS

- [](https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-pull-request-creation-cap-for-an-org
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestCreationCapForOrg.html)
- [https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-pull-request-creation-cap-for-an-org
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestCreationCapForOrg.html]()
{% endraw %}
