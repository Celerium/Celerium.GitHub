---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotContentExclusionForOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Set-GitHubCopilotContentExclusionForOrganization
---
{% raw %}

# Set-GitHubCopilotContentExclusionForOrganization

## SYNOPSIS

Set Copilot content exclusion rules for an organization

## SYNTAX

### __AllParameterSets

```
Set-GitHubCopilotContentExclusionForOrganization [-Org] <string> -Body <Object> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCopilotContentExclusionForOrganization

## DESCRIPTION

The Set-GitHubCopilotContentExclusionForOrganization cmdlet invokes the PUT method of the /orgs/{org}/copilot/content_exclusion endpoint (Set Copilot content exclusion rules for an organization)

[!NOTE]
This endpoint is in public preview and is subject to change.

Sets Copilot content exclusion path rules for an organization.
To configure these settings, go to the organization's settings on GitHub.
For more information, see "Excluding content from GitHub Copilot (https://docs.github.com/copilot/managing-copilot/configuring-and-auditing-content-exclusion/excluding-content-from-github-copilot#configuring-content-exclusions-for-your-organization)."

Organization owners can set Copilot content exclusion rules for the organization.

OAuth app tokens and personal access tokens (classic) need the 'copilot' scope to use this endpoint.
[!CAUTION]
- At this time, the API does not support comments.
When using this endpoint, any existing comments in your rules will be deleted.
- At this time, the API does not support duplicate keys.
If you submit content exclusions through the API with duplicate keys, only the last occurrence will be saved.
Earlier entries with the same key will be overwritten.

Endpoint: PUT /orgs/{org}/copilot/content_exclusion
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCopilotContentExclusionForOrganization -Org 'github' -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/copilot/content_exclusion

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

The request body.
A hashtable, object, or array that is sent as JSON
The content exclusion rules to set

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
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

OperationId: copilot/set-copilot-content-exclusion-for-organization
Category: copilot / copilot-content-exclusion-management


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#set-copilot-content-exclusion-rules-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotContentExclusionForOrganization.html)
- [https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#set-copilot-content-exclusion-rules-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotContentExclusionForOrganization.html]()
{% endraw %}
