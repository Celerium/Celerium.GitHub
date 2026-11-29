---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Collaborators/Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Collaborators
PlatyPS schema version: 2024-05-01
title: Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser
---
{% raw %}

# Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser

## SYNOPSIS

Accept a repository invitation

## SYNTAX

### __AllParameterSets

```
Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser [-InvitationId] <long> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetRepositoryAcceptInvitationForAuthenticatedUser

## DESCRIPTION

The Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser cmdlet invokes the PATCH method of the /user/repository_invitations/{invitation_id} endpoint (Accept a repository invitation)

Endpoint: PATCH /user/repository_invitations/{invitation_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser -InvitationId 1
```

Invokes PATCH /user/repository_invitations/{invitation_id}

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

### -InvitationId

The unique identifier of the invitation.

Path parameter [ invitation_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/accept-invitation-for-authenticated-user
Category: collaborators / invitations
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#accept-a-repository-invitation
https://celerium.github.io/Celerium.GitHub/site/Collaborators/Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser.html)
- [https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#accept-a-repository-invitation
https://celerium.github.io/Celerium.GitHub/site/Collaborators/Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser.html]()
{% endraw %}
