---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationReviewPatGrantRequest.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: New-GitHubOrganizationReviewPatGrantRequest
---
{% raw %}

# New-GitHubOrganizationReviewPatGrantRequest

## SYNOPSIS

Review a request to access organization resources with a fine-grained personal access token

## SYNTAX

### Default (Default)

```
New-GitHubOrganizationReviewPatGrantRequest [-Org] <string> [-PatRequestId] <long> -Action <string>
 [-Reason <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubOrganizationReviewPatGrantRequest [-Org] <string> [-PatRequestId] <long> -Body <Object>
 [-Action <string>] [-Reason <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewOrganizationReviewPatGrantRequest

## DESCRIPTION

The New-GitHubOrganizationReviewPatGrantRequest cmdlet invokes the POST method of the /orgs/{org}/personal-access-token-requests/{pat_request_id} endpoint (Review a request to access organization resources with a fine-grained personal access token)

Approves or denies a pending request to access organization resources via a fine-grained personal access token.

Only GitHub Apps can use this endpoint.

Endpoint: POST /orgs/{org}/personal-access-token-requests/{pat_request_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubOrganizationReviewPatGrantRequest -Org 'github' -PatRequestId 1 -Action 'approve' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/personal-access-token-requests/{pat_request_id}

### EXAMPLE 2

```powershell
New-GitHubOrganizationReviewPatGrantRequest -Org 'github' -PatRequestId 1 -Body @{ action = 'approve' }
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

### -Action

Action to apply to the request.

Required unless -Body is used

Allowed values:
'approve', 'deny'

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

### -PatRequestId

Unique identifier of the request for access via fine-grained personal access token.

Path parameter [ pat_request_id ]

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

### -Reason

Reason for approving or denying the request.
Max 1024 characters.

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

OperationId: orgs/review-pat-grant-request
Category: orgs / personal-access-tokens


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-a-request-to-access-organization-resources-with-a-fine-grained-personal-access-token
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationReviewPatGrantRequest.html)
- [https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-a-request-to-access-organization-resources-with-a-fine-grained-personal-access-token
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationReviewPatGrantRequest.html]()
{% endraw %}
