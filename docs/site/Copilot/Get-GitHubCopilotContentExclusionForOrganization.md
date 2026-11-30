---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotContentExclusionForOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotContentExclusionForOrganization
---
{% raw %}

# Get-GitHubCopilotContentExclusionForOrganization

## SYNOPSIS

Get Copilot content exclusion rules for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotContentExclusionForOrganization [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotContentExclusionForOrganization

## DESCRIPTION

The Get-GitHubCopilotContentExclusionForOrganization cmdlet invokes the GET method of the /orgs/{org}/copilot/content_exclusion endpoint (Get Copilot content exclusion rules for an organization)

[!NOTE]
This endpoint is in public preview and is subject to change.

Gets information about an organization's Copilot content exclusion path rules.
To configure these settings, go to the organization's settings on GitHub.
For more information, see "Excluding content from GitHub Copilot (https://docs.github.com/copilot/managing-copilot/configuring-and-auditing-content-exclusion/excluding-content-from-github-copilot#configuring-content-exclusions-for-your-organization)."

Organization owners can view details about Copilot content exclusion rules for the organization.

OAuth app tokens and personal access tokens (classic) need either the 'copilot' or 'read:org' scopes to use this endpoint.
[!CAUTION]
- At this time, the API does not support comments.
This endpoint will not return any comments in the existing rules.
- At this time, the API does not support duplicate keys.
If your content exclusion configuration contains duplicate keys, the API will return only the last occurrence of that key.
For example, if duplicate entries are present, only the final value will be included in the response.

Endpoint: GET /orgs/{org}/copilot/content_exclusion
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotContentExclusionForOrganization -Org 'github'
```

Invokes GET /orgs/{org}/copilot/content_exclusion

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

OperationId: copilot/copilot-content-exclusion-for-organization
Category: copilot / copilot-content-exclusion-management


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#get-copilot-content-exclusion-rules-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotContentExclusionForOrganization.html)
- [https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#get-copilot-content-exclusion-rules-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotContentExclusionForOrganization.html]()
{% endraw %}
