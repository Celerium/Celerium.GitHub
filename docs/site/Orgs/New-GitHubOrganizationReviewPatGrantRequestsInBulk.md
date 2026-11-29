---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationReviewPatGrantRequestsInBulk.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Orgs
PlatyPS schema version: 2024-05-01
title: New-GitHubOrganizationReviewPatGrantRequestsInBulk
---
{% raw %}

# New-GitHubOrganizationReviewPatGrantRequestsInBulk

## SYNOPSIS

Review requests to access organization resources with fine-grained personal access tokens

## SYNTAX

### Default (Default)

```
New-GitHubOrganizationReviewPatGrantRequestsInBulk [-Org] <string> -Action <string>
 [-PatRequestIds <long[]>] [-Reason <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubOrganizationReviewPatGrantRequestsInBulk [-Org] <string> -Body <Object> [-Action <string>]
 [-PatRequestIds <long[]>] [-Reason <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewOrganizationReviewPatGrantRequestsInBulk

## DESCRIPTION

The New-GitHubOrganizationReviewPatGrantRequestsInBulk cmdlet invokes the POST method of the /orgs/{org}/personal-access-token-requests endpoint (Review requests to access organization resources with fine-grained personal access tokens)

Approves or denies multiple pending requests to access organization resources via a fine-grained personal access token.

Only GitHub Apps can use this endpoint.

Endpoint: POST /orgs/{org}/personal-access-token-requests
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubOrganizationReviewPatGrantRequestsInBulk -Org 'github' -Action 'approve' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/personal-access-token-requests

### EXAMPLE 2

```powershell
New-GitHubOrganizationReviewPatGrantRequestsInBulk -Org 'github' -Body @{ action = 'approve' }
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

Action to apply to the requests.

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

### -PatRequestIds

Unique identifiers of the requests for access via fine-grained personal access token.
Must be formed of between 1 and 100 'pat_request_id' values.

Body property [ pat_request_ids ]

```yaml
Type: System.Int64[]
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

### -Reason

Reason for approving or denying the requests.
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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: orgs/review-pat-grant-requests-in-bulk
Category: orgs / personal-access-tokens


## RELATED LINKS

- [](https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-requests-to-access-organization-resources-with-fine-grained-personal-access-tokens
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationReviewPatGrantRequestsInBulk.html)
- [https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-requests-to-access-organization-resources-with-fine-grained-personal-access-tokens
https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationReviewPatGrantRequestsInBulk.html]()
{% endraw %}
