---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionPullRequestCreationCapForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Interactions
PlatyPS schema version: 2024-05-01
title: Set-GitHubInteractionPullRequestCreationCapForOrg
---
{% raw %}

# Set-GitHubInteractionPullRequestCreationCapForOrg

## SYNOPSIS

Update pull request creation cap for an org

## SYNTAX

### Default (Default)

```
Set-GitHubInteractionPullRequestCreationCapForOrg [-Org] <string> -Enabled
 [-MaxOpenPullRequests <long>] [-IncludeDrafts] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubInteractionPullRequestCreationCapForOrg [-Org] <string> -Body <Object> [-Enabled]
 [-MaxOpenPullRequests <long>] [-IncludeDrafts] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetInteractionPullRequestCreationCapForOrg

## DESCRIPTION

The Set-GitHubInteractionPullRequestCreationCapForOrg cmdlet invokes the PATCH method of the /orgs/{org}/interaction-limits/pulls/creation-cap endpoint (Update pull request creation cap for an org)

Updates the pull request creation cap for an organization.
The cap limits the total number
of open pull requests a user can have across all public repositories in the organization
at one time.

Only users with admin access to the organization can configure the cap.

Endpoint: PATCH /orgs/{org}/interaction-limits/pulls/creation-cap
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubInteractionPullRequestCreationCapForOrg -Org 'github' -Enabled -Body @{ key = 'value' }
```

Invokes PATCH /orgs/{org}/interaction-limits/pulls/creation-cap

### EXAMPLE 2

```powershell
Set-GitHubInteractionPullRequestCreationCapForOrg -Org 'github' -Body @{ enabled = $true }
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

### -Enabled

Whether the pull request creation cap is enabled

Required unless -Body is used

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -IncludeDrafts

Whether draft pull requests count toward the pull request creation cap

Body property [ include_drafts ]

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

### -MaxOpenPullRequests

The maximum number of open pull requests a user can have at one time

Body property [ max_open_pull_requests ]

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: interactions/update-pull-request-creation-cap-for-org
Category: interactions / orgs


## RELATED LINKS

- [](https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#update-pull-request-creation-cap-for-an-org
https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionPullRequestCreationCapForOrg.html)
- [https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#update-pull-request-creation-cap-for-an-org
https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionPullRequestCreationCapForOrg.html]()
{% endraw %}
