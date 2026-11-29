---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Campaigns/Remove-GitHubCampaign.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Campaigns
PlatyPS schema version: 2024-05-01
title: Remove-GitHubCampaign
---
{% raw %}

# Remove-GitHubCampaign

## SYNOPSIS

Delete a campaign for an organization

## SYNTAX

### __AllParameterSets

```
Remove-GitHubCampaign [-Org] <string> [-CampaignNumber] <long> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveCampaign

## DESCRIPTION

The Remove-GitHubCampaign cmdlet invokes the DELETE method of the /orgs/{org}/campaigns/{campaign_number} endpoint (Delete a campaign for an organization)

Deletes a campaign in an organization.

The authenticated user must be an owner or security manager for the organization to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint.

Endpoint: DELETE /orgs/{org}/campaigns/{campaign_number}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubCampaign -Org 'github' -CampaignNumber 1
```

Invokes DELETE /orgs/{org}/campaigns/{campaign_number}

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

### -CampaignNumber

The campaign number.

Path parameter [ campaign_number ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: campaigns/delete-campaign
Category: campaigns / campaigns


## RELATED LINKS

- [](https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#delete-a-campaign-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Campaigns/Remove-GitHubCampaign.html)
- [https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#delete-a-campaign-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Campaigns/Remove-GitHubCampaign.html]()
{% endraw %}
