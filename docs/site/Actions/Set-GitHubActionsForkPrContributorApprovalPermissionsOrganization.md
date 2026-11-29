---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization
---
{% raw %}

# Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization

## SYNOPSIS

Set fork PR contributor approval permissions for an organization

## SYNTAX

### Default (Default)

```
Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization [-Org] <string>
 -ApprovalPolicy <string> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization [-Org] <string> -Body <Object>
 [-ApprovalPolicy <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetActionsForkPrContributorApprovalPermissionsOrganization

## DESCRIPTION

The Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization cmdlet invokes the PUT method of the /orgs/{org}/actions/permissions/fork-pr-contributor-approval endpoint (Set fork PR contributor approval permissions for an organization)

Sets the fork PR contributor approval policy for an organization.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: PUT /orgs/{org}/actions/permissions/fork-pr-contributor-approval
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization -Org 'github' -ApprovalPolicy 'first_time_contributors_new_to_github' -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/actions/permissions/fork-pr-contributor-approval

### EXAMPLE 2

```powershell
Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization -Org 'github' -Body @{ approval_policy = 'first_time_contributors_new_to_github' }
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

### -ApprovalPolicy

The policy that controls when fork PR workflows require approval from a maintainer.

Required unless -Body is used

Body property [ approval_policy ]

Allowed values:
'first_time_contributors_new_to_github', 'first_time_contributors', 'all_external_contributors'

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

OperationId: actions/set-fork-pr-contributor-approval-permissions-organization
Category: actions / permissions


## RELATED LINKS

- [](https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-fork-pr-contributor-approval-permissions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization.html)
- [https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-fork-pr-contributor-approval-permissions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsForkPrContributorApprovalPermissionsOrganization.html]()
{% endraw %}
