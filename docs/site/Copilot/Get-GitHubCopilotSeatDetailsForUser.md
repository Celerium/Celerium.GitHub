---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotSeatDetailsForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotSeatDetailsForUser
---
{% raw %}

# Get-GitHubCopilotSeatDetailsForUser

## SYNOPSIS

Get Copilot seat assignment details for a user

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotSeatDetailsForUser [-Org] <string> [-Username] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotSeatDetailsForUser

## DESCRIPTION

The Get-GitHubCopilotSeatDetailsForUser cmdlet invokes the GET method of the /orgs/{org}/members/{username}/copilot endpoint (Get Copilot seat assignment details for a user)

[!NOTE]
This endpoint is in public preview and is subject to change.

Gets the GitHub Copilot seat details for a member of an organization who currently has access to GitHub Copilot.

The seat object contains information about the user's most recent Copilot activity.
Users must have telemetry enabled in their IDE for Copilot in the IDE activity to be reflected in 'last_activity_at'.
For more information about activity data, see Metrics data properties for GitHub Copilot (https://docs.github.com/copilot/reference/metrics-data).

Only organization owners can view Copilot seat assignment details for members of their organization.

OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'read:org' scopes to use this endpoint.

Endpoint: GET /orgs/{org}/members/{username}/copilot
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotSeatDetailsForUser -Org 'github' -Username 'octocat'
```

Invokes GET /orgs/{org}/members/{username}/copilot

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

### -Username

The handle for the GitHub user account.

Path parameter [ username ]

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

OperationId: copilot/get-copilot-seat-details-for-user
Category: copilot / copilot-user-management


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#get-copilot-seat-assignment-details-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotSeatDetailsForUser.html)
- [https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#get-copilot-seat-assignment-details-for-a-user
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotSeatDetailsForUser.html]()
{% endraw %}
